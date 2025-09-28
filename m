From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kuyen-icons: init at 2.0, antu-icons: init at 2.0
Date: Sun, 28 Sep 2025 06:59:21 +0000
Message-ID: <396633.rc2384741616@nixpkgs.nixlore.dev>
In-Reply-To: <396633.patch.f2a46eaf24a4@nixpkgs.nixlore.dev>
References: <396633@nixpkgs.nixlore.dev> <396633.patch.f2a46eaf24a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396633#discussion_r2384741616
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antu-icons/package.nix b/pkgs/by-name/an/antu-icons/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    owner = "froodo_alexis";
> +    repo = "Antu-icons";
> +    rev = "a12a9e559b59c8ded47531e299a5516718ef9a28";
> +    hash = "sha256-CLcr+X/b0moVEBV0O/dzCDq4w5G2+KRLUBdqKm0eAKA=";
> +  };
> +

please add nix-update-scrpt
