From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: 4.4.1 -> 4.4.2
Date: Sat, 16 Dec 2023 20:16:57 +0000
Message-ID: <273734.c1858922114@nixpkgs.nixlore.dev>
In-Reply-To: <273734@nixpkgs.nixlore.dev>
References: <273734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273734#issuecomment-1858922114
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

This package doesn't build for me with this update:

```
building '/nix/store/ql2g2hk6n174j57iwbchcr4m6f56l8fp-warzone2100_src.tar.xz.drv'...

trying https://downloads.sourceforge.net/warzone2100/releases/4.4.1/warzone2100_src.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   394  100   394    0     0    598      0 --:--:-- --:--:-- --:--:--   597
100   365  100   365    0     0    137      0  0:00:02  0:00:02 --:--:--   366
100  467M  100  467M    0     0  50.9M      0  0:00:09  0:00:09 --:--:-- 73.4M
error: hash mismatch in fixed-output derivation '/nix/store/ql2g2hk6n174j57iwbchcr4m6f56l8fp-warzone2100_src.tar.xz.drv':
         specified: sha256-8vbwO4PXEOyZqGiSz1yqhe8jfe4E4iv908mc+8xuH8I=
            got:    sha256-O5Yqxqp1vKYr8uvAZ1SdsI/kocOzg0KRCirCqqvLrN4=
error: 1 dependencies of derivation '/nix/store/p5z3dbm245fkwvh00s6rfn3z7rc4lbrf-warzone2100-4.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cl73whndym0mls859x6ig4rpqy4wzxa4-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w6x8wr414666nnrxps0d30ddiw5pl3sm-nixos-system-labo-23.11.1779.cf28ee258fd5.drv' failed to build
```

I tried to dinf something about this error, but nothing interesting. Any Idea ?
