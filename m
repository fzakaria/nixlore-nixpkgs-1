From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bt-dualboot: init at 1.0.1
Date: Tue, 24 Feb 2026 09:31:06 +0000
Message-ID: <404468.rc2845607355@nixpkgs.nixlore.dev>
In-Reply-To: <404468.rc2844307125@nixpkgs.nixlore.dev>
References: <404468@nixpkgs.nixlore.dev> <404468.rc2844307125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404468#discussion_r2845607355
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/bt-dualboot/package.nix b/pkgs/by-name/bt/bt-dualboot/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "bt-dualboot";
> +  version = "1.0.1";
> +
> +  src = fetchPypi {

Thank you! I did not know that there are Python-specific contribution guidelines. I just changed it; with `fetchFromGitHub`, I can now also integrate `nix-update-script`.
