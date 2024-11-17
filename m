From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2: 1.9.1 -> 2.0.0
Date: Sun, 17 Nov 2024 01:56:40 +0000
Message-ID: <353266.c2480887415@nixpkgs.nixlore.dev>
In-Reply-To: <353266@nixpkgs.nixlore.dev>
References: <353266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353266#issuecomment-2480887415
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg buid error:
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  505k    0  505k    0     0  5369k      0 --:--:-- --:--:-- --:--:-- 10.4M
unpacking source archive /build/v2.0.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/ahgg0i96w0cy9hyvcwwjmrsc7jnbidiv-source.drv':
         specified: sha256-njxjXdedhKK7bn9XmQte6CrEiZlHQ+4C2lulrqmwaKQ=
            got:    sha256-/CRdvnKRWTASnSc3Px4ydXq5oIAXoyUcB0ioDuKlY0w=
error: 1 dependencies of derivation '/nix/store/19ff8pbnnkn5h0mzx7yma8p67dbdmfdi-f2-2.0.0-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/nhss801k8da3xajr5f6nzdg1qykjzmfy-f2-2.0.0.drv' failed to build
```
