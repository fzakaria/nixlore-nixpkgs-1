From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 3.0.0 -> 3.0.1
Date: Mon, 30 Dec 2024 11:20:32 +0000
Message-ID: <369347.c2565351298@nixpkgs.nixlore.dev>
In-Reply-To: <369347@nixpkgs.nixlore.dev>
References: <369347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369347#issuecomment-2565351298
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another hash mismatch, this time in the go modules hash:

```
hash mismatch in fixed-output derivation '/nix/store/xsk9d6grcwapdc8qi9f1kkljizad3xwn-prometheus-3.0.1-go-modules.drv':
        likely URL: (unknown)
         specified: sha256-MP7B7gVRQnspXLLNmPH8t3DYKbsQkDV9hPJYbM2rB9M=
            got:    sha256-c96YnWPLH/tbGRb2Zlqrl3PXSZvI+NeYTGlef6REAOw=
```
