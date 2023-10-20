From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.57 -> 2.4.58
Date: Fri, 20 Oct 2023 19:50:06 +0000
Message-ID: <262075.c1773312911@nixpkgs.nixlore.dev>
In-Reply-To: <262075@nixpkgs.nixlore.dev>
References: <262075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262075#issuecomment-1773312911
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 262075` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  80 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd ,apacheHttpdPackages_2_4.apacheHttpd ,apacheHttpd_2_4)
- apacheHttpd.dev (apacheHttpdPackages.apacheHttpd.dev ,apacheHttpdPackages_2_4.apacheHttpd.dev ,apacheHttpd_2_4.dev)
- apacheHttpd.doc (apacheHttpdPackages.apacheHttpd.doc ,apacheHttpdPackages_2_4.apacheHttpd.doc ,apacheHttpd_2_4.doc)
- apacheHttpd.man (apacheHttpdPackages.apacheHttpd.man ,apacheHttpdPackages_2_4.apacheHttpd.man ,apacheHttpd_2_4.man)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- mod_ca (apacheHttpdPackages.mod_ca)
- mod_crl (apacheHttpdPackages.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- mod_csr (apacheHttpdPackages.mod_csr)
- mod_dnssd (apacheHttpdPackages.mod_dnssd)
- mod_fastcgi (apacheHttpdPackages.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- mod_ocsp (apacheHttpdPackages.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- mod_pkcs12 (apacheHttpdPackages.mod_pkcs12)
- mod_python (apacheHttpdPackages.mod_python)
- mod_scep (apacheHttpdPackages.mod_scep)
- mod_spkac (apacheHttpdPackages.mod_spkac)
- mod_timestamp (apacheHttpdPackages.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.nemo-fileroller
- cinnamon.nemo-with-extensions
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
- haxe (haxe_4_2)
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
- mapcache
- mate.mate-user-share
- modsecurity_standalone
- modsecurity_standalone.nginx
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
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

For the first try stop_httpd test failed for mod_tile, but on second try it passed too
