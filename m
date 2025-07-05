From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hostname-debian: set main program and use in more places
Date: Sat, 05 Jul 2025 11:54:28 +0000
Message-ID: <422282.c3038833738@nixpkgs.nixlore.dev>
In-Reply-To: <422282@nixpkgs.nixlore.dev>
References: <422282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422282#issuecomment-3038833738
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> xdg-utils-test.drv

```
❯ nom-build -A xdg-utils.tests
these 3 derivations will be built:
  /nix/store/p3r5dzi9ap4sxsd4mqmjsgfyi6z6q0gb-xdg-utils-1.2.1.drv
  /nix/store/vb7y3wwzvcjby9sngfdy4pngnpxx7byq-kernelkisser.png.drv
  /nix/store/qp3zz4n2vdap99ydxfmsqfwcggg50jmy-xdg-mime-test.drv
kernelkisser.png> building '/nix/store/vb7y3wwzvcjby9sngfdy4pngnpxx7byq-kernelkisser.png.drv'
xdg-utils> building '/nix/store/p3r5dzi9ap4sxsd4mqmjsgfyi6z6q0gb-xdg-utils-1.2.1.drv' on 'ssh://hexa@build1.darmstadt.ccc.de'
kernelkisser.png> 
kernelkisser.png> trying https://staging.cohostcdn.org/attachment/0f5d9832-0cda-4d07-b35f-832b287feb6c/kernelkisser.png
kernelkisser.png>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
kernelkisser.png>                                  Dload  Upload   Total   Spent    Left  Speed
kernelkisser.png>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
kernelkisser.png> 100  150k    0  150k    0     0   151k      0 --:--:-- --:--:-- --:--:--  302k
error: hash mismatch in fixed-output derivation '/nix/store/vb7y3wwzvcjby9sngfdy4pngnpxx7byq-kernelkisser.png.drv':
           likely URL: https://staging.cohostcdn.org/attachment/0f5d9832-0cda-4d07-b35f-832b287feb6c/kernelkisser.png https://static1.e621.net/data/0e/76/0e7672980d48e48c2d1373eb2505db5a.png
            specified: sha256-SL95tM1AjOi7vDnCyT10s0tvQvc+ZSZBbkNOYXfbOy0=
                  got: sha256-UrZclZZqAizqZgZxqya3tG8vApWoqQs29xhuz7brJG8=
        expected path: /nix/store/b1id7i4xs4lfln5xjni08p0n2p1nphsp-kernelkisser.png
             got path: /nix/store/ch7j8b8yp7i50pwc0ax2v6cjna67myff-kernelkisser.png
```

> @ofborg test zfs_2_3

```
/nix/store/xns6v2607r1na3a0nksmifx2c71sp4wx-vm-test-run-installer-zfs-root
/nix/store/vpn1qcqfwzqpq380d0dd5wxsqnm8gra8-vm-test-run-zfs_2_3
