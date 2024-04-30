From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.libretranslate: 1.5.6 -> 1.5.7
Date: Tue, 30 Apr 2024 14:55:31 +0000
Message-ID: <306084.c2085565158@nixpkgs.nixlore.dev>
In-Reply-To: <306084@nixpkgs.nixlore.dev>
References: <306084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306084#issuecomment-2085565158
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release tag was recreated or something.

```
these 2 derivations will be built:
  /nix/store/wc8i81j1cgfadaac59a1kxwqavw8d9xd-source.drv
  /nix/store/7hcyavavk8d0i1yvi3n953b34s23g5ph-python3.11-libretranslate-1.5.7.drv
building '/nix/store/wc8i81j1cgfadaac59a1kxwqavw8d9xd-source.drv'...

trying https://github.com/LibreTranslate/LibreTranslate/archive/refs/tags/v1.5.7.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  528k    0  528k    0     0  1068k      0 --:--:-- --:--:-- --:--:-- 1068k
unpacking source archive /build/v1.5.7.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/wc8i81j1cgfadaac59a1kxwqavw8d9xd-source.drv':
         specified: sha256-McP70IQS8V3KR51D6pqUd4gB6ixMdZESUPM0Ks3dYW8=
            got:    sha256-lOVi/809ig+KtiNwdt9Wovn+2Q8I6amps1sZ5JJy7WE=
error: 1 dependencies of derivation '/nix/store/7hcyavavk8d0i1yvi3n953b34s23g5ph-python3.11-libretranslate-1.5.7.drv' failed to build
```

https://github.com/NixOS/nixpkgs/pull/308018
