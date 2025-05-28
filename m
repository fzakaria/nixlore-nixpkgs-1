From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: fix eval
Date: Wed, 28 May 2025 07:00:30 +0000
Message-ID: <411634.rc2111087299@nixpkgs.nixlore.dev>
In-Reply-To: <411634.patch.fb24b403c17c@nixpkgs.nixlore.dev>
References: <411634@nixpkgs.nixlore.dev> <411634.patch.fb24b403c17c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411634#discussion_r2111087299
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
> @@ -62,7 +59,7 @@ in
>  
>        services.discourse = {
>          enable = true;
> -        inherit admin package;

This has to be parametrized as it's a passthru in the package. I started a rewrite here https://github.com/NixOS/nixpkgs/pull/401991/files#r2061292655
