From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blastem: init at 0.6.2-unstable-2024-03-31
Date: Wed, 10 Apr 2024 11:42:06 +0000
Message-ID: <301312.rc1559292012@nixpkgs.nixlore.dev>
In-Reply-To: <301312.patch.36da6659911b@nixpkgs.nixlore.dev>
References: <301312@nixpkgs.nixlore.dev> <301312.patch.36da6659911b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301312#discussion_r1559292012
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blastem/package.nix b/pkgs/by-name/bl/blastem/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  src = fetchhg {
> +    url = "https://www.retrodev.com/repos/blastem";
> +    rev = "48ab1e3e5df5";
> +    hash = "sha256-UZl5fIE7LJqxwS8kFJ3xr8BJyHF60dnRNeA5k7lAuxg=";
> +  };
> +
> +  nativeBuildInputs = [

No `wrapGAppsHook` needed?
