From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackhole: init at 0.6.1
Date: Mon, 15 Dec 2025 15:51:03 +0000
Message-ID: <413992.rc2619965270@nixpkgs.nixlore.dev>
In-Reply-To: <413992.patch.36aac433f999@nixpkgs.nixlore.dev>
References: <413992@nixpkgs.nixlore.dev> <413992.patch.36aac433f999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413992#discussion_r2619965270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackhole/package.nix b/pkgs/by-name/bl/blackhole/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "BlackHole";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jFKi5LJdTOMFa1mErH6WsjgCtLCKzwpgn2+T3Fp9MtQ=";
> +  };
> +
> +  nativeBuildInputs = [
> +    xcbuildHook
> +    apple-sdk

Is that not buildInputs?
