From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colo: init at 0.4.1
Date: Wed, 25 Dec 2024 03:52:44 +0000
Message-ID: <367664.rc1897082167@nixpkgs.nixlore.dev>
In-Reply-To: <367664.patch.0939c4c45c9b@nixpkgs.nixlore.dev>
References: <367664@nixpkgs.nixlore.dev> <367664.patch.0939c4c45c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367664#discussion_r1897082167
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colo/package.nix b/pkgs/by-name/co/colo/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-HjEYC7FUHpxNWy/nUVO65O3f/RdT9hYZc3TpcqP3SSM=";
> +
> +  meta = {
> +    description = "Displays colors in various color spaces";
> +    homepage = "https://aloso.github.io/colo";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ llakala ];
> +    platforms = lib.platforms.all;

Rust sure doesn't support *all* platforms that Nixpkgs supports. You can just leave it empty if it works on all platforms *that Rust supports*.
