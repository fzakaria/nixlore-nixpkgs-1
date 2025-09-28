From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kuyen-icons: init at 2.0, antu-icons: init at 2.0
Date: Sun, 28 Sep 2025 06:59:40 +0000
Message-ID: <396633.rc2384742957@nixpkgs.nixlore.dev>
In-Reply-To: <396633.patch.8b5ee78f1940@nixpkgs.nixlore.dev>
References: <396633@nixpkgs.nixlore.dev> <396633.patch.8b5ee78f1940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396633#discussion_r2384742957
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kuyen-icons/package.nix b/pkgs/by-name/ku/kuyen-icons/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchFromGitLab,
> +  hicolor-icon-theme,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "kuyen-icons";
> +  version = "2.0";
> +

Same for this package
