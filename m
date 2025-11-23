From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kuyen-icons: init at 2.0, antu-icons: init at 2.0
Date: Sun, 23 Nov 2025 01:05:43 +0000
Message-ID: <396633.rc2553624603@nixpkgs.nixlore.dev>
In-Reply-To: <396633.patch.f2a46eaf24a4@nixpkgs.nixlore.dev>
References: <396633@nixpkgs.nixlore.dev> <396633.patch.f2a46eaf24a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396633#discussion_r2553624603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antu-icons/package.nix b/pkgs/by-name/an/antu-icons/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "antu-icons";
> +  version = "2.0"; # https://www.opendesktop.org/p/1188266/
> +
> +  src = fetchFromGitLab {
> +    owner = "froodo_alexis";
> +    repo = "Antu-icons";
> +    rev = "a12a9e559b59c8ded47531e299a5516718ef9a28";

Sad that they are no longer tagging releases https://gitlab.com/froodo_alexis/Antu-icons/-/tags
