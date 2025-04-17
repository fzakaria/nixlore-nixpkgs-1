From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: init at 0.1.04160940
Date: Thu, 17 Apr 2025 09:03:26 +0000
Message-ID: <399308.c2812250231@nixpkgs.nixlore.dev>
In-Reply-To: <399308@nixpkgs.nixlore.dev>
References: <399308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399308#issuecomment-2812250231
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix run github:NixOS/nixpkgs#codex
error: hash mismatch in fixed-output derivation '/nix/store/nx9f7yv3hr33sh7hyl6pziqvxx7018ga-source.drv':
         specified: sha256-FW03PSmeyJPDPpWw4XEqKZQqEwjOV2VFVQWXmXBevYU=
            got:    sha256-+LC6h5251ZKcEszsx/XlteDTkpguCvvWSAmpHUbM6FQ=
```
