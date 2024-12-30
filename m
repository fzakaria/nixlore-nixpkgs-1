From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.7 -> 2.5.4
Date: Mon, 30 Dec 2024 11:52:06 +0000
Message-ID: <363684.c2565382591@nixpkgs.nixlore.dev>
In-Reply-To: <363684@nixpkgs.nixlore.dev>
References: <363684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363684#issuecomment-2565382591
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same one as the PR
```
$ nix-build -E '(import <nixpkgs>{}).fetchurl { url = "mirror://gnu/libtool/libtool-2.5.4.tar.gz"; }'
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/ycz5g17wc5v5zzldb1vwnl8vn0avdkwj-libtool-2.5.4.tar.gz.drv
building '/nix/store/ycz5g17wc5v5zzldb1vwnl8vn0avdkwj-libtool-2.5.4.tar.gz.drv'...

trying https://ftpmirror.gnu.org/libtool/libtool-2.5.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 1969k  100 1969k    0     0  3136k      0 --:--:-- --:--:-- --:--:-- 15.1M
error: hash mismatch in fixed-output derivation '/nix/store/ycz5g17wc5v5zzldb1vwnl8vn0avdkwj-libtool-2.5.4.tar.gz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-2o67LOTc9GuQCY2vliz/po9LT2LqYPeY0O8Skp7eat8=
```
