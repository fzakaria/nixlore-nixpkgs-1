From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.perl538Packages.XMLSAX
Date: Sat, 27 Jul 2024 02:13:59 +0000
Message-ID: <330308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330308
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsLLVM.perl538Packages.XMLSAX`

### Build log
```
Running phase: installPhase
install flags: SHELL=/nix/store/zpvgzm6x3dhw0ai7ciw06w1ibhh2ap5r-bash-5.2p26/bin/bash pkgconfigdir=/nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/pkgconfig m4datadir=/nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/aclocal aclocaldir=/nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/aclocal install
Manifying 6 pod documents
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/Intro.pod
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/DocumentLocator.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/ParserFactory.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/NoUnicodeExt.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/Exception.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/UnicodeExt.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/Reader.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/XMLDecl.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/EncodingDetect.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/Productions.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/DTDDecls.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/DebugHandler.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/DocType.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/Reader/UnicodeExt.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/Reader/Stream.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/Reader/String.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/Reader/NoUnicodeExt.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/XML/SAX/PurePerl/Reader/URI.pm
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX.3
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::DocumentLocator.3
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::Intro.3
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::ParserFactory.3
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::PurePerl.3
Installing /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::PurePerl::Reader.3
Appending installation info to /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/5.38.2/aarch64-linux/perllocal.pod
Can't locate XML/SAX.pm in @INC (you may need to install the XML::SAX module) (@INC entries checked: /nix/store/7j233c7czgnzw0lkm3a8klm9n14fbd42-perl-aarch64-unknown-linux-gnu-5.38.2-mini/lib/perl5/cross_perl/5.38.2 /nix/store/i0vlqc70wj76sx3qkfncwwwi2sfkvxaj-perl-aarch64-unknown-linux-gnu-5.38.2/lib/perl5/5.38.2 /nix/store/i0vlqc70wj76sx3qkfncwwwi2sfkvxaj-perl-aarch64-unknown-linux-gnu-5.38.2/lib/perl5/5.38.2/aarch64-linux /nix/store/i0vlqc70wj76sx3qkfncwwwi2sfkvxaj-perl-aarch64-unknown-linux-gnu-5.38.2/lib/perl5/site_perl/5.38.2 /nix/store/i0vlqc70wj76sx3qkfncwwwi2sfkvxaj-perl-aarch64-unknown-linux-gnu-5.38.2/lib/perl5/site_perl/5.38.2/aarch64-linux /nix/store/xggr6z092xqyyq4bkp4v37i09pk1cyv3-perl5.38.2-XML-NamespaceSupport-1.12-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2 /nix/store/xggr6z092xqyyq4bkp4v37i09pk1cyv3-perl5.38.2-XML-NamespaceSupport-1.12-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/aarch64-linux /nix/store/z5d6hn3bnsg9ik33hpdxzgzv1mqqn8lv-perl5.38.2-XML-SAX-Base-1.09-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2 /nix/store/z5d6hn3bnsg9ik33hpdxzgzv1mqqn8lv-perl5.38.2-XML-SAX-Base-1.09-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.38.2/aarch64-linux /nix/store/2y5ljhhgrdsbbyq4zzg3vwbisp7nzl8c-perl5.38.2-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl .).
BEGIN failed--compilation aborted.
make: *** [Makefile:743: install_sax_pureperl] Error 2
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

No maintainer, `git blame` says @dasJ made *recent* changes that are related.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330308
