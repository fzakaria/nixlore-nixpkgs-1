From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init at 0.9.0
Date: Fri, 30 May 2025 08:06:49 +0000
Message-ID: <412257.rc2115366297@nixpkgs.nixlore.dev>
In-Reply-To: <412257.rc2115268178@nixpkgs.nixlore.dev>
References: <412257@nixpkgs.nixlore.dev> <412257.rc2115268178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412257#discussion_r2115366297
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "auyer";
> +    repo = "Protonup-rs";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-wD0R1aVYcLwTg21k3fHu+asTjYq9vI0X9GzyVg5yAvw=";
> +  };
> +
> +  cargoHash = "sha256-6FQDpL74h13eughrB+ZDnWQ3zb2XDRwe/TtOYY4PK9I=";

Looks like this is set to true by default in the build-support drv, but I explicitly specified it as you suggested
