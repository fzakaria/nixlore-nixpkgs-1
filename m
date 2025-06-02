From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.3
Date: Mon, 02 Jun 2025 18:32:34 +0000
Message-ID: <413231.rc2121888539@nixpkgs.nixlore.dev>
In-Reply-To: <413231.patch.cd90fbd9ccfa@nixpkgs.nixlore.dev>
References: <413231@nixpkgs.nixlore.dev> <413231.patch.cd90fbd9ccfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413231#discussion_r2121888539
X-GitHub-Login: commiterate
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

Just to double check, was this extra newline intentional?
