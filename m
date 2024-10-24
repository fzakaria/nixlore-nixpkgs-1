From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rethink-sans: init at 0-unstable-2023-10-11
Date: Thu, 24 Oct 2024 10:31:34 +0000
Message-ID: <303589.rc1814722459@nixpkgs.nixlore.dev>
In-Reply-To: <303589.rc1807745300@nixpkgs.nixlore.dev>
References: <303589@nixpkgs.nixlore.dev> <303589.rc1807745300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303589#discussion_r1814722459
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rethink-sans/package.nix b/pkgs/by-name/re/rethink-sans/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "20d5980cd14ce827e82d7fc58d758f7cc5086c91";
> +    hash = "sha256-qoiruy6cSE4Aew3fboYv1lOHDjuFoTMzJqT3xhRkXB8=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 fonts/variable/*.ttf fonts/ttf/*.ttf -t $out/share/fonts/opentype

I am made of stupid
