From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-config: init at 0.33.1
Date: Wed, 21 Aug 2024 01:44:06 +0000
Message-ID: <318459.rc1724178857@nixpkgs.nixlore.dev>
In-Reply-To: <318459.rc1724154754@nixpkgs.nixlore.dev>
References: <318459@nixpkgs.nixlore.dev> <318459.rc1724154754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318459#discussion_r1724178857
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildFlags = [ "pkg-config"];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 pkg-config -t $out/bin

Makes sense. Feel free to resolve this.
