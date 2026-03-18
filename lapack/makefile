include ../make.inc

LIBSOURCE = dladiv.o dlae2.o dlaev2.o dlanst.o dlansy.o dlapy2.o dlapy3.o dlarf.o dlarfb.o \
dlarfg.o dlarft.o dlartg.o dlascl.o dlaset.o dlasr.o dlasrt.o dlassq.o dlatrd.o dorg2l.o dorg2r.o \
dorgql.o dorgqr.o dorgtr.o dsteqr.o dsterf.o dsyev.o dsytd2.o dsytrd.o zheev.o zhetd2.o zhetrd.o \
zlacgv.o zladiv.o zlanhe.o zlarf.o zlarfb.o zlarfg.o zlarft.o zlascl.o zlaset.o zlasr.o zlassq.o zlatrd.o \
zsteqr.o zung2l.o zung2r.o zungql.o zungqr.o zungtr.o dlamch.o ilaenv.o ieeeck.o

liblapack.a: $(LIBSOURCE)
	-rm liblapack.a
	ar vq liblapack.a $(LIBSOURCE) 

#
# targets
#
#all: lib

clean:
	-/bin/rm -f *.o *.mod liblapack.a *~  

.f.o:
	$(FC) $(OFLAG) $(INCS) -c $*.f
