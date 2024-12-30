From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 3.0.0 -> 3.0.1
Date: Mon, 30 Dec 2024 10:25:01 +0000
Message-ID: <369347.c2565290439@nixpkgs.nixlore.dev>
In-Reply-To: <369347@nixpkgs.nixlore.dev>
References: <369347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369347#issuecomment-2565290439
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/74s6iwll68jnga8gwgp2fpbkm6cd37zy-prometheus-web-ui-3.0.1.tar.gz.drv':
        likely URL: https://github.com/prometheus/prometheus/releases/download/v3.0.1/prometheus-web-ui-3.0.1.tar.gz
         specified: sha256-a3xyStDsutLjYIEm7t3WilmvO36eMHvd4pOtZYYsJCM=
            got:    sha256-MP7B7gVRQnspXLLNmPH8t3DYKbsQkDV9hPJYbM2rB9M=
error: 1 dependencies of derivation '/nix/store/r2iqrznh64fj4wqvjk76bhad8cjy2wiy-prometheus-3.0.1.drv' failed to build
```
