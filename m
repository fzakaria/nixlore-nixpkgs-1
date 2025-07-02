From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fawltydeps: init at 0.20.0
Date: Wed, 02 Jul 2025 22:51:08 +0000
Message-ID: <420483.rc2181108392@nixpkgs.nixlore.dev>
In-Reply-To: <420483.patch.591a9fba70f6@nixpkgs.nixlore.dev>
References: <420483@nixpkgs.nixlore.dev> <420483.patch.591a9fba70f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420483#discussion_r2181108392
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fawltydeps/package.nix b/pkgs/by-name/fa/fawltydeps/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  writableTmpDirAsHomeHook,

You mentioned needing this to avoid a warning from pytest, but I don't actually see it being used below?
