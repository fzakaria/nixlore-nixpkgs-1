From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fawltydeps: init at 0.20.0
Date: Thu, 03 Jul 2025 08:37:16 +0000
Message-ID: <420483.rc2182203746@nixpkgs.nixlore.dev>
In-Reply-To: <420483.rc2181108392@nixpkgs.nixlore.dev>
References: <420483@nixpkgs.nixlore.dev> <420483.rc2181108392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420483#discussion_r2182203746
X-GitHub-Login: Aleksanaa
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

Sorry, I didn't push
