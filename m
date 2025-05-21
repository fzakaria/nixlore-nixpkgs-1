From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 14:31:21 +0000
Message-ID: <409314.rc2100454248@nixpkgs.nixlore.dev>
In-Reply-To: <409314.patch.fa78a47b47fd@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev> <409314.patch.fa78a47b47fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#discussion_r2100454248
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -0,0 +1,44 @@
> +import ./make-test-python.nix (
> +  { lib, ... }:
> +  let
> +    serivcePort = 9090;

A typo
```suggestion
    servicePort = 9090;
```
