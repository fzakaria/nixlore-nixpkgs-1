From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.61 -> 2.4.62
Date: Thu, 18 Jul 2024 05:59:32 +0000
Message-ID: <328011.r2184778350@nixpkgs.nixlore.dev>
In-Reply-To: <328011@nixpkgs.nixlore.dev>
References: <328011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328011#pullrequestreview-2184778350
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes looks, tests are happy, nixpkgs-review shows no new failure.

Result of `nixpkgs-review pr 328011` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)

  84 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd ,apacheHttpdPackages_2_4.apacheHttpd ,apacheHttpd_2_4)
- apacheHttpd.dev (apacheHttpdPackages.apacheHttpd.dev ,apacheHttpdPackages_2_4.apacheHttpd.dev ,apacheHttpd_2_4.dev)
- apacheHttpd.doc (apacheHttpdPackages.apacheHttpd.doc ,apacheHttpdPackages_2_4.apacheHttpd.doc ,apacheHttpd_2_4.doc)
- apacheHttpd.man (apacheHttpdPackages.apacheHttpd.man ,apacheHttpdPackages_2_4.apacheHttpd.man ,apacheHttpd_2_4.man)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- budgie-control-center
- budgie-control-center.debug
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.nemo-fileroller
- cinnamon.nemo-with-extensions
- collision
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- file-roller
- gnome-terminal
- gnome-user-share
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- insync-nautilus
- mapcache
- mate.mate-user-share
- modsecurity_standalone
- modsecurity_standalone.nginx
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- neko
- pantheon.file-roller-contract
- papers
- papers.dev
- papers.devdoc
- perl536Packages.GoferTransporthttp
- perl536Packages.GoferTransporthttp.devdoc
- perl536Packages.libapreq2
- perl536Packages.mod_perl2
- perl536Packages.mod_perl2.devdoc
- perl538Packages.GoferTransporthttp
- perl538Packages.GoferTransporthttp.devdoc
- perl538Packages.libapreq2
- perl538Packages.mod_perl2
- perl538Packages.mod_perl2.devdoc
- phosh
- phosh-mobile-settings
- xsecurelock

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
