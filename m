From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.4.5 -> 4.4.6
Date: Thu, 17 Apr 2025 09:16:50 +0000
Message-ID: <399365.c2812281558@nixpkgs.nixlore.dev>
In-Reply-To: <399365@nixpkgs.nixlore.dev>
References: <399365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399365#issuecomment-2812281558
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> might be a me problem but when running wireshark I get this error:

I can't even build it:

```
$ nix-build -A wireshark
these 2 derivations will be built:
  /nix/store/qkrzkinb3kgwn939jkx49ixinqp5r1il-source.drv
  /nix/store/79h9dvbp9nwzxm5wcd4h73szad3zbmyy-wireshark-qt-4.4.6.drv
building '/nix/store/qkrzkinb3kgwn939jkx49ixinqp5r1il-source.drv'...

trying https://gitlab.com/api/v4/projects/wireshark%2Fwireshark/repository/archive.tar.gz?sha=v4.4.6
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 58.1M    0 58.1M    0     0  6851k      0 --:--:--  0:00:08 --:--:-- 6575k
unpacking source archive /build/archive.tar.gz?sha=v4.4.6
error: hash mismatch in fixed-output derivation '/nix/store/qkrzkinb3kgwn939jkx49ixinqp5r1il-source.drv':
         specified: sha256-N1ZPiKlkov2ICL6QO2MNlTtxyFv7VlKba8XqB8ctFoI=
            got:    sha256-dzVlHxrXVCSMP4ZfyUq4N9UvL941C50Zto6Mb78LnfQ=
error: 1 dependencies of derivation '/nix/store/79h9dvbp9nwzxm5wcd4h73szad3zbmyy-wireshark-qt-4.4.6.drv' failed to build
```
