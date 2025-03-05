From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Wed, 05 Mar 2025 17:13:44 +0000
Message-ID: <386060.rc1981841374@nixpkgs.nixlore.dev>
In-Reply-To: <386060.rc1980660541@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev> <386060.rc1980660541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#discussion_r1981841374
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
> @@ -4,6 +4,7 @@ import ../make-test-python.nix (
>      lib,
>  
>      lts ? true,
> +    appArmor ? false,

The idea is that AA is more like a general setting like LTS, and not an individual test itself. So we might want to check more combinations later on.

I'll still change this.
