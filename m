From: "darkyzhou" <darkyzhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.perl538Packages.XMLSAX
Date: Sat, 08 Mar 2025 17:27:11 +0000
Message-ID: <330308.c2708406089@nixpkgs.nixlore.dev>
In-Reply-To: <330308@nixpkgs.nixlore.dev>
References: <330308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330308#issuecomment-2708406089
X-GitHub-Login: darkyzhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any updates? I also got this error with `nix build nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.perl540Packages.XMLSAX`

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jyyiymaxx89bpyvkaaziqq00pl0i99yb-XML-SAX-1.02.tar.gz
source root is XML-SAX-1.02
setting SOURCE_DATE_EPOCH to timestamp 1560478357 of file "XML-SAX-1.02/MANIFEST"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for XML::SAX
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash
cp lib/XML/SAX/ParserFactory.pm blib/lib/XML/SAX/ParserFactory.pm
cp lib/XML/SAX/PurePerl/UnicodeExt.pm blib/lib/XML/SAX/PurePerl/UnicodeExt.pm
cp lib/XML/SAX/PurePerl/DTDDecls.pm blib/lib/XML/SAX/PurePerl/DTDDecls.pm
cp lib/XML/SAX/PurePerl/Reader/URI.pm blib/lib/XML/SAX/PurePerl/Reader/URI.pm
cp lib/XML/SAX.pm blib/lib/XML/SAX.pm
cp lib/XML/SAX/PurePerl/XMLDecl.pm blib/lib/XML/SAX/PurePerl/XMLDecl.pm
cp lib/XML/SAX/DocumentLocator.pm blib/lib/XML/SAX/DocumentLocator.pm
cp lib/XML/SAX/PurePerl/Reader/Stream.pm blib/lib/XML/SAX/PurePerl/Reader/Stream.pm
cp lib/XML/SAX/PurePerl/Reader/UnicodeExt.pm blib/lib/XML/SAX/PurePerl/Reader/UnicodeExt.pm
cp lib/XML/SAX/Intro.pod blib/lib/XML/SAX/Intro.pod
cp lib/XML/SAX/PurePerl/DocType.pm blib/lib/XML/SAX/PurePerl/DocType.pm
cp lib/XML/SAX/PurePerl/Reader.pm blib/lib/XML/SAX/PurePerl/Reader.pm
cp lib/XML/SAX/PurePerl/Productions.pm blib/lib/XML/SAX/PurePerl/Productions.pm
cp lib/XML/SAX/PurePerl/DebugHandler.pm blib/lib/XML/SAX/PurePerl/DebugHandler.pm
cp lib/XML/SAX/PurePerl/Exception.pm blib/lib/XML/SAX/PurePerl/Exception.pm
cp lib/XML/SAX/PurePerl/Reader/NoUnicodeExt.pm blib/lib/XML/SAX/PurePerl/Reader/NoUnicodeExt.pm
cp lib/XML/SAX/PurePerl/EncodingDetect.pm blib/lib/XML/SAX/PurePerl/EncodingDetect.pm
cp lib/XML/SAX/PurePerl/NoUnicodeExt.pm blib/lib/XML/SAX/PurePerl/NoUnicodeExt.pm
cp lib/XML/SAX/PurePerl/Reader/String.pm blib/lib/XML/SAX/PurePerl/Reader/String.pm
cp lib/XML/SAX/PurePerl.pm blib/lib/XML/SAX/PurePerl.pm
Manifying 6 pod documents
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: SHELL=/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash pkgconfigdir=/nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/pkgconfig m4datadir=/nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/aclocal aclocaldir=/nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/aclocal install
Manifying 6 pod documents
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/DocumentLocator.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/Intro.pod
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/ParserFactory.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/Exception.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/XMLDecl.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/Productions.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/EncodingDetect.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/DocType.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/UnicodeExt.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/DebugHandler.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/Reader.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/DTDDecls.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/NoUnicodeExt.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/Reader/Stream.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/Reader/String.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/Reader/UnicodeExt.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/Reader/NoUnicodeExt.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/Reader/URI.pm
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX.3
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::PurePerl.3
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::Intro.3
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::DocumentLocator.3
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::PurePerl::Reader.3
Installing /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::ParserFactory.3
Appending installation info to /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/5.40.0/aarch64-linux/perllocal.pod
Can't locate XML/SAX.pm in @INC (you may need to install the XML::SAX module) (@INC entries checked: /nix/store/l7j4aj8lnbrq8d18w1lkkgdmm5hdb6a0-perl-aarch64-unknown-linux-gnu-5.40.0-mini/lib/perl5/cross_perl/5.40.0 /nix/store/71jszfi28mb02wx5542cj62rqmx701cy-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0 /nix/store/71jszfi28mb02wx5542cj62rqmx701cy-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/aarch64-linux /nix/store/71jszfi28mb02wx5542cj62rqmx701cy-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/site_perl/5.40.0 /nix/store/71jszfi28mb02wx5542cj62rqmx701cy-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/site_perl/5.40.0/aarch64-linux /nix/store/zqrn8zmmlrhal5hz1yfblryps34nfpak-perl5.40.0-XML-NamespaceSupport-1.12-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0 /nix/store/zqrn8zmmlrhal5hz1yfblryps34nfpak-perl5.40.0-XML-NamespaceSupport-1.12-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/aarch64-linux /nix/store/2ncp24w91y21s6iljfxj0fwg1l3jrayi-perl5.40.0-XML-SAX-Base-1.09-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0 /nix/store/2ncp24w91y21s6iljfxj0fwg1l3jrayi-perl5.40.0-XML-SAX-Base-1.09-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/aarch64-linux /nix/store/7anbbkg3849y60l1avqh1xvizf5cxqbi-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl .).
BEGIN failed--compilation aborted.
make: *** [Makefile:743: install_sax_pureperl] Error 2
```
