From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlock: init at 0.1.0
Date: Tue, 27 Feb 2024 10:01:20 +0000
Message-ID: <290344.rc1503962951@nixpkgs.nixlore.dev>
In-Reply-To: <290344.rc1503937849@nixpkgs.nixlore.dev>
References: <290344@nixpkgs.nixlore.dev> <290344.rc1503937849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290344#discussion_r1503962951
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    cairo
> +    expat
> +    fribidi

I went through and added them as the build errored or threw warnings. AFAICT they are all required
