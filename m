From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd package rewrite
Date: Sun, 26 Nov 2023 00:53:50 +0000
Message-ID: <269620.c1826456099@nixpkgs.nixlore.dev>
In-Reply-To: <269620@nixpkgs.nixlore.dev>
References: <269620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269620#issuecomment-1826456099
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a diff in systemdMinimal

```
+ /nix/store/7pxp8bgm6g7lbrksklsr8i39b1a4z7kx-systemd-minimal-libs-254.3.drv:{dev}
      • The environments do not match:
          mesonFlags=''
          -Dversion-tag=254.3 -Dtime-epoch=1690536449 -Dmode=release -Ddbuspolicydir=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/share/dbus-1/system.d -Ddbussessionservicedir=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/share/dbus-1/services -Ddbussystemservicedir=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/share/dbus-1/system-services -Dpam=false -Dpamconfdir=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/etc/pam.d -Drootprefix=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9 -Dpkgconfiglibdir=/02qcpld1y6xhs5gz9bchpxaw0xdhmsp5dv88lh25r2ss44kh8dxz/lib/pkgconfig -Dpkgconfigdatadir=/02qcpld1y6xhs5gz9bchpxaw0xdhmsp5dv88lh25r2ss44kh8dxz/share/pkgconfig -Dloadkeys-path=/nix/store/h61z387009jczng21m881kr10lys2f2w-kbd-2.6.3/bin/loadkeys -Dsetfont-path=/nix/store/h61z387009jczng21m881kr10lys2f2w-kbd-2.6.3/bin/setfont -Dtty-gid=3 -Ddebug-shell=/nix/store/x88ivkf7rmrhd5x3cvyv5vh3zqqdnhsk-bash-interactive-5.2-p15/bin/bash -Dglib=false -Dtests=false -Dacl=false -Danalyze=false -Daudit=false -Dgcrypt=false -Dimportd=false -Dlz4=false -Dhomed=false -Dlogind=false -Dlocaled=false -Dhostnamed=false -Dmachined=false -Dnetworkd=false -Doomd=false -Dpolkit=false -Dlibcryptsetup=false -Dportabled=false -Dhwdb=false -Dremote=false -Dtimedated=false -Dtimesyncd=false -Duserdb=false -Dcoredump=false -Dfirstboot=false -Dresolve=false -Dsplit-usr=false -Dlibcurl=false -Dlibidn=false -Dlibidn2=false -Dfirstboot=false -Dsysusers=false -Drepart=false -Dsysupdate=false -Dquotacheck=false -Dldconfig=false -Dsmack=true -Db_pie=true -Dinstall-sysconfdir=false -Dsbat-distro=nixos -Dsbat-distro-summary=NixOS -Dsbat-distro-url=https://nixos.org/ -Dsbat-distro-pkgname=systemd-minimal-libs -Dsbat-distro-version=254.3 -Dsystem-uid-max=999 -Dsystem-gid-max=999 -Dsysvinit-path= -Dsysvrcnd-path= -Dsulogin-path=/nix/store/05dii7y9kgxz85yv31kgpc0dmwgnmyvp-util-linux-minimal-2.39.2-login/bin/sulogin -Dnologin-path=/nix/store/05dii7y9kgxz85yv31kgpc0dmwgnmyvp-util-linux-minimal-2.39.2-login/bin/nologin -Dmount-path=/nix/store/904n4i7lf2q4y3n4q8rnhdwlgx0vlic3-util-linux-minimal-2.39.2-mount/bin/mount -Dumount-path=/nix/store/904n4i7lf2q4y3n4q8rnhdwlgx0vlic3-util-linux-minimal-2.39.2-mount/bin/umount -Dcreate-log-dirs=false -Ddefault-hierarchy=unified -Dman=true -Defi=false -Dbootloader=false -Dukify=false -Dbashcompletiondir=no -Dzshcompletiondir=no -Dnss-myhostname=false -Dnss-mymachines=false -Dnss-resolve=false -Dnss-systemd=false -Dbpf-framework=false -Dtpm2=false -Dutmp=true -Dgshadow=true -Didn=true -Dkmod=true -Dkmod-path=/nix/store/djaryncvgyybm8qrzznhxby2wsbdvh8l-kmod-31/bin/kmod
```

![image](https://github.com/NixOS/nixpkgs/assets/56650223/b07ef7f1-5566-4640-9b81-1db22d8f7ea2)
