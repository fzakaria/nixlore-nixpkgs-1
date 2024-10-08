From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not sign with package `qdigidoc` and eID card
Date: Tue, 08 Oct 2024 09:12:37 +0000
Message-ID: <334397.c2399300510@nixpkgs.nixlore.dev>
In-Reply-To: <334397@nixpkgs.nixlore.dev>
References: <334397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334397#issuecomment-2399300510
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ls -1 /nix/store | grep qdigidoc
2g549d111vrkfbq9j587kdgl5g7r6ws6-qdigidoc-4.5.1
3bb76xb2f9vbp08m7gzwjd62znvh1siw-qdigidoc-4.5.1.drv
3q6mivd9mci6bfnj3f25ynfria1xylqc-qdigidoc-4.5.1.drv
4vjv6mkbrfin2zza3lqawy230dll4aa1-qdigidoc-4.4.0.drv
aq70nnpwk28myzjqj75pf91j8ri722wv-qdigidoc-4.4.0.drv
blxvc790z8qwq3mpkqh06rsdfrs8pw7w-qdigidoc-4.4.0
cf2xm5w6csvqsjdcpnbp2wm25mdf3795-qdigidoc4-4.5.1.tar.gz.drv
d61vjsk8jcyjwp6z7lxyd60aigsw6dnp-qdigidoc-4.4.0
gq3z3djxk8889l77h4d6rkvjzr1gi3fw-qdigidoc4-4.4.0.tar.gz.drv
h3dn7hm1418sn02jbfnrbzm0dz673wad-qdigidoc-4.5.1
xjdnyj1y9p05ai4wy19c341hw4h9draj-qdigidoc4-4.5.1.tar.gz.drv
```

```
Locale: English / en_US.UTF-8

Application version: 4.5.1.0 (64 bit)
OS: NixOS 24.05 (Uakari) (x86_64/x86_64)
CPU: AMD Ryzen 5 PRO 4650U with Radeon Graphics
Kernel: Linux 6.6.48 #1-NixOS SMP PREEMPT_DYNAMIC Thu Aug 29 15:33:59 UTC 2024 x86_64

Libraries:
QT (5.15.14)
OpenSSL build (OpenSSL 3.0.14 4 Jun 2024)
OpenSSL current (OpenSSL 3.0.14 4 Jun 2024)


Arguments: qdigidoc4
Library paths: /run/wrappers/lib/qt-5.15.14/plugins;/home/getreu/.local/share/flatpak/exports/lib/qt-5.15.14/plugins;/var/lib/flatpak/exports/lib/qt-5.15.14/plugins;/home/getreu/.nix-profile/lib/qt-5.15.14/plugins;/nix/profile/lib/qt-5.15.14/plugins;/home/getreu/.local/state/nix/profile/lib/qt-5.15.14/plugins;/etc/profiles/per-user/getreu/lib/qt-5.15.14/plugins;/nix/var/nix/profiles/default/lib/qt-5.15.14/plugins;/run/current-system/sw/lib/qt-5.15.14/plugins;/nix/store/xyfd3kivhl8l19z6f1nca1sifw8qil5x-qtwayland-5.15.14-bin/lib/qt-5.15.14/plugins;/nix/store/3qbs5345yryd3hqa7k6rx62hy4lgnla2-qttools-5.15.14-bin/lib/qt-5.15.14/plugins;/nix/store/w6qv3dkfpaypz0la90qmqkw6iipgcgs5-qtdeclarative-5.15.14-bin/lib/qt-5.15.14/plugins;/nix/store/h3rmffy5vgrxnvrc33xmliv0qgd6z2i5-qtsvg-5.15.14-bin/lib/qt-5.15.14/plugins;/nix/store/il26vhy43mha5pwyjg9pr2qa9m6a3kzx-qtbase-5.15.14-bin/lib/qt-5.15.14/plugins;/nix/store/h3dn7hm1418sn02jbfnrbzm0dz673wad-qdigidoc-4.5.1/bin
URLs:
CONFIG_URL: https://id.eesti.ee/config.json
SID-PROXY-URL: https://dd-sid.ria.ee/v1
SIDV2-PROXY-URL: https://dd-sid.ria.ee/v1
SID-SK-URL: https://dd-sid.ria.ee/v1
SIDV2-SK-URL: https://dd-sid.ria.ee/v1
MID-PROXY-URL: https://dd-mid.ria.ee/mid-api
MID-SK-URL: https://dd-mid.ria.ee/mid-api
RPUUID: is set by default
TSL_URL: https://ec.europa.eu/tools/lotl/eu-lotl.xml
TSA_URL: https://eid-dd.ria.ee/ts
SIVA_URL: https://siva.eesti.ee/V3/validate
CDOC2:
CDOC2-DEFAULT: false
CDOC2-USE-KEYSERVER: true
CDOC2-DEFAULT-KEYSERVER: ria-test

TSL signing certs:
Patrick Kremer (Signature)
European Commission
European Commission
JEROEN ARNOLD L RATHE
APOSTOLOS APLADAS
CONSTANTIN-ADRIAN CROITORU

TSL cache:
eu-lotl-pivot-335.xml (335)
eu-lotl-pivot-341.xml (341)
eu-lotl.xml (346)
g0xdp6w34ric1mdh8g7r0v8h85idkcg1-eu-lotl-pivot-300.xml (300)

Central Configuration:

Smart Card service status: Running
Smart Card readers:
Alcor Micro AU9540 00 00 max APDU size 65536
Reader state: EMPTY
USB info:
Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 002 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 002 Device 002: ID 5986:2130 Bison Electronics Inc. Integrated Camera
Bus 003 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
Bus 004 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 004 Device 002: ID 058f:9540 Alcor Micro Corp. AU9540 Smartcard Reader
Bus 005 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
Bus 006 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 006 Device 002: ID 0489:e0cd Foxconn / Hon Hai MediaTek Bluetooth Adapter
Bus 007 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
```
