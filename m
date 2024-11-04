From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: init at 1.6.1
Date: Mon, 04 Nov 2024 13:32:39 +0000
Message-ID: <350284.rc1827738753@nixpkgs.nixlore.dev>
In-Reply-To: <350284.rc1827734543@nixpkgs.nixlore.dev>
References: <350284@nixpkgs.nixlore.dev> <350284.rc1827734543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350284#discussion_r1827738753
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  cargoHash = "sha256-EpwgvaunShETZqH7v3Dux60pGLeBOtBZhpbDi7Eows4=";
> +
> +  nativeBuildInputs = [
> +    cairo
> +    pango
> +    pkg-config
> +    blueprint-compiler

Hi.
I had `wrapGAppsHook4` in the nativeBuildInputs but then I removed it and it still worked. I wasn't sure if it was necessary.
