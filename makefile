executable:
	cd lapack; make; cd ../blas; make; cd ../src; make
tar:
	find . -name "*.f"  -print  > List
	find . -name "*.c"   -print >> List
	find . -name make.inc -print >> List
	find . -name "make.inc.*" -print >> List
	find . -name "makefile" -print >> List
	find . -name "INPHON" -print >> List
	find . -name "POSCAR" -print >> List
	find . -name "FORCES" -print >> List
	find . -name "runphon" -print >> List
	find . -name "README" -print >> List
	find . -name "LICENSE.txt" -print >> List
	tar -cf - `cat List` manual.pdf | compress > phon.tar.Z
	-/bin/rm List

clean:
	cd src;	rm *.o *.mod phon
vclean:
	cd src; rm  *.o *.mod phon ../lapack/liblapack.a ../lapack/*.o ../blas/libblas.a ../blas/*.o
