From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.3
Date: Tue, 03 Jun 2025 09:06:23 +0000
Message-ID: <413231.rc2123207479@nixpkgs.nixlore.dev>
In-Reply-To: <413231.rc2121888539@nixpkgs.nixlore.dev>
References: <413231@nixpkgs.nixlore.dev> <413231.rc2121888539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413231#discussion_r2123207479
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -1,41 +1,41 @@
>  {
>    lib,
>    stdenv,
> +  fetchFromGitHub,
> +  nixosTests,
> +

yeh I semantically separated things that are of type `drv` and anything that is not.
