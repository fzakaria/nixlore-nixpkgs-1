From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] apacheHttpd: 2.4.61 -> 2.4.62
Date: Thu, 18 Jul 2024 06:35:37 +0000
Message-ID: <328098.r2184841917@nixpkgs.nixlore.dev>
In-Reply-To: <328098@nixpkgs.nixlore.dev>
References: <328098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328098#pullrequestreview-2184841917
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review is happy, tests seem fine. Waiting for OfBorg confirmation, I do not have access to my aarch64 builder right now.

Result of `nixpkgs-review pr 328098` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  83 packages built:

- apacheHttpd
- apacheHttpd.dev
- apacheHttpd.doc
- apacheHttpd.man
- apacheHttpdPackages.mod_auth_mellon
- apacheHttpdPackages.mod_ca
- apacheHttpdPackages.mod_crl
- apacheHttpdPackages.mod_cspnonce
- apacheHttpdPackages.mod_csr
- apacheHttpdPackages.mod_dnssd
- apacheHttpdPackages.mod_fastcgi
- apacheHttpdPackages.mod_itk
- apacheHttpdPackages.mod_mbtiles
- apacheHttpdPackages.mod_ocsp
- apacheHttpdPackages.mod_perl
- apacheHttpdPackages.mod_pkcs12
- apacheHttpdPackages.mod_python
- apacheHttpdPackages.mod_scep
- apacheHttpdPackages.mod_spkac
- apacheHttpdPackages.mod_tile
- apacheHttpdPackages.mod_timestamp
- apacheHttpdPackages.mod_wsgi3
- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.nemo-fileroller
- cinnamon.nemo-with-extensions
- collision
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- gnome.file-roller
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-terminal
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- gnome.nautilus-python.dev
- gnome.nautilus-python.devdoc
- gnome.nautilus-python.doc
- gnome.nautilus.dev
- gnome.nautilus.devdoc
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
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
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- neko
- pantheon.file-roller-contract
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
- tomcat_connectors
- xsecurelock

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
