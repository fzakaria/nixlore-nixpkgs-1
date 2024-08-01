From: "sinh-x" <sinh-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viber: 16.1.0.37 -> 21.8.0.11
Date: Thu, 01 Aug 2024 08:58:40 +0000
Message-ID: <323215.c2262463259@nixpkgs.nixlore.dev>
In-Reply-To: <323215@nixpkgs.nixlore.dev>
References: <323215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323215#issuecomment-2262463259
X-GitHub-Login: sinh-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is hash-mismatch with viber latest on unstable channel.

```
viber.deb> trying https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
viber.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
viber.deb>                                  Dload  Upload   Total   Spent    Left  Speed
viber.deb> 100  154M  100  154M    0     0  23.2M      0  0:00:06  0:00:06 --:--:-- 24.7M
error: hash mismatch in fixed-output derivation '/nix/store/v5zzfp2z0a6q4b4f4qrjfpbdqx9417vm-viber.deb.drv':
         specified: sha256-RrObmN21QOm5nk0R2avgCH0ulrfiUIo2PnyYWvQaGVw=
            got:    sha256-9WHiI2WlsgEhCPkrQoAunmF6lSb2n5RgQJ2+sdnSShM=
```
