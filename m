From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Thu, 17 Apr 2025 02:10:22 +0000
Message-ID: <398799.rc2048076241@nixpkgs.nixlore.dev>
In-Reply-To: <398799.patch.aa31eb2b610e@nixpkgs.nixlore.dev>
References: <398799@nixpkgs.nixlore.dev> <398799.patch.aa31eb2b610e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398799#discussion_r2048076241
X-GitHub-Login: Aleksanaa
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

```suggestion
    license = lib.licenses.asl20;
```
