From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 2.13.3 -> 2.13.4
Date: Fri, 16 Feb 2024 16:41:54 +0000
Message-ID: <289096.c1948852485@nixpkgs.nixlore.dev>
In-Reply-To: <289096@nixpkgs.nixlore.dev>
References: <289096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289096#issuecomment-1948852485
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get different source hash:

```
$ nix-build -A cppcheck
these 2 derivations will be built:
  /nix/store/y3vakzqw2x12ncjxm5jlvn7021zyzkfm-source.drv
  /nix/store/rqxyc4wrd23v8p86x17wdmb48108gjwy-cppcheck-2.13.4.drv
building '/nix/store/y3vakzqw2x12ncjxm5jlvn7021zyzkfm-source.drv'...

trying https://github.com/danmar/cppcheck/archive/2.13.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 3560k    0 3560k    0     0  2161k      0 --:--:--  0:00:01 --:--:-- 3430k
unpacking source archive /build/2.13.4.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/y3vakzqw2x12ncjxm5jlvn7021zyzkfm-source.drv':
         specified: sha256-YCE4TAi5eNUosQMsTn0kEcUh1AVw4rssrj+xB+ef4bE=
            got:    sha256-Bz8ACCsxKfN1Y8TpS+oD/6lixLItL1TQR0Ud4gj1txk=
error: 1 dependencies of derivation '/nix/store/rqxyc4wrd23v8p86x17wdmb48108gjwy-cppcheck-2.13.4.drv' failed to build
```
