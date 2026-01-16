%Morphologie math√©matique
%Erosion et dilatation
I1=imread('miniMorpho.png');
I1 = double(I1)
B1 = strel('square', 3);
C1 = strel('diamond',1);
dilat = imdilate(I1,B1);
figure(1)
subplot(1,2,1)
imshow('miniMorpho.png')
title('image originale')
subplot(1,2,2)
imshow(dilat)
title('image aprÈs dilatation avec B1')
dilat2 = imdilate(I1,C1);
figure(2)
subplot(1,2,1)
imshow('miniMorpho.png')
title('image originale')
subplot(1,2,2)
imshow(dilat2)
title('image aprÈs dilatation avec C1')

erod = imerode(I1,B1)
figure(3)
subplot(1,2,1)
imshow('miniMorpho.png')
title('image originale')
subplot(1,2,2)
imshow(erod)
title('image aprÈs erosion avec B1')
erod1 = imerode(I1,C1)
figure(4)
subplot(1,2,1)
imshow('miniMorpho.png')
title('image originale')
subplot(1,2,2)
imshow(erod1)
title('image aprÈs erosion avec C1')

diffd = dilat-I1;
figure(5)
subplot(1,2,1)
imshow(diffd,[])
title('DiffÈrence entre l image et le dilatÈ avec l ÈlÈment structurant B1')
subplot(1,2,2)
diffd1 = dilat2-I1;
imshow(diffd1,[])
title('DiffÈrence entre l image et le dilatÈ avec l ÈlÈment structurant C1')

diffe=I1-erod;
figure(6)
subplot(2,1,1)
imshow(diffe,[])
title('DiffÈrence entre l image et l erodÈ avec l element B1')
diffe2=I1-erod1;
subplot(2,1,2)
imshow(diffe2,[])
title('DiffÈrence entre l image et l erodÈ avec l element C1')

%ouverture et fermeture
ouverture1=imopen(I1,B1)
figure(7)
subplot(2,2,1)
imshow('miniMorpho.png')
title('image originale')
subplot(2,2,2)
imshow(ouverture1)
title('premi√®re ouverture avec B1')
ouverture2=imopen(ouverture1,B1)
subplot(2,2,3)
imshow(ouverture2)
title('deuxi√®me ouverture avec B1')
ouverture3=imopen(ouverture2,B1)
subplot(2,2,4)
imshow(ouverture3)
title('troisi√®me ouverture avec B1')

fermeture1 = imclose(I1,C1)
figure(8)
subplot(2,2,1)
imshow('miniMorpho.png')
title('Image originale')
subplot(2,2,2)
imshow(fermeture1)
title('premi√®re fermeture avec B1')
fermeture2 = imclose(fermeture1,C1)
subplot(2,2,3)
imshow(fermeture2)
title('deuxi√®me fermeture avec B1')
fermeture3 = imclose(fermeture2,C1)
subplot(2,2,4)
imshow(fermeture3)
title('TroisiÈme fermeture avec B1')

figure(9)
for i=1:4
    B=strel('square',2*i+1)
    op = imopen(double(I1),B)
    subplot(2,2,i)
    imshow(op)
    title(sprintf('%de ouverture avec B^%d', i,i))
end

figure(10)
for i=1:4
    B=strel('square',2*i+1)
    op = imclose(double(I1),B)
    subplot(2,2,i)
    imshow(op)
    title(sprintf('%de fermeture avec B^%d', i,i))
end
%niveau de gris
I2 = imread('cameraman.pgm');
I2= double(I2);
I2=imread('cameraman.pgm');
figure(11)
subplot(1,2,1)
imshow('cameraman.pgm')
title('Image originale')
[disk] = create_disk(5);
I2_dilat = imdilate(double(I2),disk);
subplot(1,2,2)
imshow(I2_dilat,[])
title('Image apr√®s dilatation')

figure(12)
subplot(1,2,1)
imshow('cameraman.pgm')
title('Image originale')
I2_erod = imerode(double(I2),disk);
subplot(1,2,2)
imshow(I2_erod,[])
title('Image apr√®s erosion')
figure(11)
subplot(1,2,1)
imshow('cameraman.pgm')
title('Image originale')

figure(13)
subplot(1,2,1)
imshow('cameraman.pgm')
title('Image originale')
[disk] = create_disk(5);
I2_ouverture = imopen(double(I2),disk);
subplot(1,2,2)
imshow(I2_ouverture,[])
title('Image apr√®s ouverture')

figure(14)
subplot(1,2,1)
imshow('cameraman.pgm')
title('Image originale')
I2_fermeture = imclose(double(I2),disk);
subplot(1,2,2)
imshow(I2_fermeture,[])
title('Image apr√®s fermeture')

%classification des grains
%pr√©traitement
i3 = imread('Seeds.png');
i3 = double(i3);
max_val = max(i3);
min_val = min(i3);
I3_norm=mat2gray(i3);
figure(15)
subplot(1,2,1)
imshow('Seeds.png')
title('Image normal')
subplot(1,2,2)
imshow(I3_norm,[]);
title('image apr√®s normalisation')
im3_seuiller = I3_norm> 0.5;
figure(16)
imshow(im3_seuiller)
title('seuillage de l image normalis√©')

I3_lisse = imopen(im3_seuiller,disk)
figure(17)
imshow(I3_lisse)
title('lissage de l image seuiller')
bord = zeros(size(I3_lisse),'like', I3_lisse);
bord(1,:)=1;
bord(:,1)=1;
bord(end,:)=1;
bord(:,end)=1;
graines_bord = imreconstruct(bord, I3_lisse);
figure(18)
subplot(1,2,1)
imshow(graines_bord)
title('graine du bord')
imcleane = I3_lisse - graines_bord;
subplot(1,2,2)
imshow(imcleane)
title('image sans les graines du bord')
%Granulom√©trie
figure(19)
for i=1:20
    B=strel('disk',i);
    op = imopen(imcleane,B)
    subplot(5,4,i)
    imshow(op,[])
    title(sprintf('ouverture nb = %d',i))
    t = PropSeed(op);
    NbGraines(i) = size(t,1);
end
figure(20)
plot(1:20, NbGraines)
title('Nombre de graines')
grid on

mask1 = create_disk(20)
grosse = imopen(imcleane,mask1);
figure(21)
subplot(1,3,1)
imshow(grosse,[])
title('grosse graine')
mask2= create_disk(17)
moyenne_grosse = imopen(imcleane,mask2);
moyenne = grosse- moyenne_grosse;
subplot(1,3,2)
imshow(moyenne,[])
title('Moyenne graines')
petit=imcleane-moyenne_grosse;
subplot(1,3,3)
imshow(petit,[])
title('Petite graine')
%plus loin
tab = PropSeed(imcleane);   
aires = tab(:,1);
excen = tab(:,2);
scatter(aires, excen, '.');
xlabel('Aire');
ylabel('ExcentricitÈ');
title('Nuage de points');
grid on;
nb_petite_graine =sum(aires<1000)
nb_moyenne_graine = sum(aires>1000 & aires <2500)
nb_grosse_graine = sum (aires>=2500)