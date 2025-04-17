From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Thu, 17 Apr 2025 06:38:11 +0000
Message-ID: <398799.rc2048332906@nixpkgs.nixlore.dev>
In-Reply-To: <398799.rc2048076241@nixpkgs.nixlore.dev>
References: <398799@nixpkgs.nixlore.dev> <398799.rc2048076241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398799#discussion_r2048332906
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-ament-build/package.nix b/pkgs/by-name/ca/cargo-ament-build/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cargo plugin for use with colcon workspaces";
> +    homepage = "https://github.com/ros2-rust/cargo-ament-build";
> +    license = with lib.licenses; [ asl20 ];

**This is simply harassment**
