From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/34]_libxml2:_2.11.5_=E2=86=92_2.12.3_+_compat_pat?= =?utf-8?q?ches?=
Date: Sat, 02 Dec 2023 17:50:09 +0000
Message-ID: <269060.c1837213807@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060#issuecomment-1837213807
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is quite a lot of breakage: https://www.spinics.net/lists/fedora-devel/msg316773.html

Here is the list partly cleaned from attributes that do not exist in Nixpkgs or build without issue. I am building on `build01.nix-community.org`:

- [ ] `0ad` @chvp 
- [x] `abiword` https://gitlab.gnome.org/World/AbiWord/-/merge_requests/16
- [x] `apacheHttpd`
- [x] `atril` :construction:  https://github.com/mate-desktop/atril/pull/597
- [ ] `audacious-plugins` @thiagokokada 
- [ ] `badwolf` @laalsaas 
- [ ] `dcmtk` @iimog 
- [ ] ~~`evolution-data-server`~~ appears to build, at least without goa and oauth (disabled to avoid rebuilding webkit)
- [ ] `gdl` :construction:  https://gitlab.gnome.org/GNOME/gdl/-/merge_requests/4
- [x] `gnome-builder`
- [x] `grilo-plugins` :construction: https://gitlab.gnome.org/GNOME/grilo-plugins/-/merge_requests/140
- [ ] `gsequencer`
- [ ] `gtkpod`
- [x] `gtranslator` :construction: https://gitlab.gnome.org/GNOME/gtranslator/-/merge_requests/164
- [x] `guestfs-tools`
- [x] `gupnp-av`
- [x] `gupnp`
- [x] `inkscape` https://gitlab.com/inkscape/inkscape/-/merge_requests/6123
- [ ] `kdelibs3`
- [ ] `kdelibs`
- [ ] `kdewebdev`
- [ ] `lash`
- [x] `libcmis`
- [x] `libgsf` :construction: https://gitlab.gnome.org/GNOME/libgsf/-/merge_requests/14
- [x] `libguestfs`
- [x] `libiio` https://github.com/analogdevicesinc/libiio/pull/1098
- [ ] `libmodsecurity` @Izorkin 
- [x] `libmusicbrainz5`
- [x] `libsoup`
- [x] `libvirt-glib` new version released
- [x] `libvirt` new version released
- [x] `libvisio` :construction: https://gerrit.libreoffice.org/c/libvisio/+/160542
- [x] `libxmlxx3`
- [x] `libxmlxx`
- [ ] `lxappearance-obconf`
- [ ] `obconf-qt` @NixOS/lxqt 
- [ ] `obconf` @SFrijters 
- [x] openconnect :construction: https://gitlab.com/openconnect/openconnect/-/merge_requests/505
- [ ] `openlierox`
- [x] `osinfo-db-tools`
- [x] `perlPackages.XMLLibXML`
- [x] `php.extensions.dom`
- [ ] `pidgin-sipe`
- [x] `python3.pkgs.beautifulsoup4`: https://bugs.launchpad.net/beautifulsoup/+bug/2045481
- [x] `gnpython3.pkgs.html5-parser`
- [ ] `rPackages.xml2` https://github.com/r-lib/xml2/releases/tag/v1.3.6
- [ ] `rPackages.XML` patches do not apply cleanly https://github.com/omegahat/XML/commits/master/ cc @jbedo 
- [ ] `snapper` @markuskowa 
- [ ] `twinkle` @mkg20001 
- [ ] `virt-top` @anthonyroussel 
- [ ] `virt-viewer` cc @Atemu 
- [x] `xed`
- [ ] `xmlcopyeditor` cc @candeira @wegank 
- [x] `xmlsec1`
- [ ] `xmlstarlet` cc @NickCao 
- [ ] `zabbix` cc @mmahut @PsyanticY
