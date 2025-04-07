From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kuyen-icons: init at 2.0, antu-icons: init at 2.0
Date: Mon, 07 Apr 2025 02:39:43 +0000
Message-ID: <396633.rc2030380424@nixpkgs.nixlore.dev>
In-Reply-To: <396633.patch.f2a46eaf24a4@nixpkgs.nixlore.dev>
References: <396633@nixpkgs.nixlore.dev> <396633.patch.f2a46eaf24a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396633#discussion_r2030380424
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antu-icons/package.nix b/pkgs/by-name/an/antu-icons/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitLab,
> +  hicolor-icon-theme,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "antu-icons";
> +  version = "2.0";

The latest upstream tag/version mentioned on GitLab is [0.9.4](https://gitlab.com/froodo_alexis/kuyen-icons/-/releases/0.9.4) so it will be `0.9.4-unstable-2024-07-04`, but after that they started releasing/assigning the version not in GitLab, but in [openDesktop.org](https://www.opendesktop.org/p/1290492/), and the latest version there is 2.0 pointing to the specified commits in the package.

So...it not really a post-version/unstable commit
