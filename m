From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 1.0.2
Date: Fri, 23 May 2025 19:14:18 +0000
Message-ID: <408513.rc2105273090@nixpkgs.nixlore.dev>
In-Reply-To: <408513.rc2105237446@nixpkgs.nixlore.dev>
References: <408513@nixpkgs.nixlore.dev> <408513.rc2105237446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408513#discussion_r2105273090
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  buildInputs = [
> +    libxkbcommon
> +    openssl
> +  ];
> +
> +  env = {
> +    VERGEN_GIT_COMMIT_DATE = "2025-05-01";
> +    VERGEN_GIT_SHA = finalAttrs.src.tag;

All the other packages I've looked at either do this, or say "Nixpkgs" which is even weirder IMO. I'm not sure if we can even get the raw rev in this case since we're using the tarball from GitHub which doesn't contain commit information
