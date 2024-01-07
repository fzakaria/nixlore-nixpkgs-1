From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add nssTools as a runtime dependency
Date: Sun, 07 Jan 2024 01:27:46 +0000
Message-ID: <279252.rc1443886747@nixpkgs.nixlore.dev>
In-Reply-To: <279252.patch.0148d8e4d299@nixpkgs.nixlore.dev>
References: <279252@nixpkgs.nixlore.dev> <279252.patch.0148d8e4d299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279252#discussion_r1443886747
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
> @@ -4,6 +4,8 @@
>  , nix-update-script
>  , testers
>  , symfony-cli
> +, nssTools
> +, makeWrapper

Use `makeBinaryWrapper` instead, for a better compatibility with Darwin archs.
