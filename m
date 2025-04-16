From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Wed, 16 Apr 2025 15:51:54 +0000
Message-ID: <398799.rc2047234932@nixpkgs.nixlore.dev>
In-Reply-To: <398799.patch.aa31eb2b610e@nixpkgs.nixlore.dev>
References: <398799@nixpkgs.nixlore.dev> <398799.patch.aa31eb2b610e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398799#discussion_r2047234932
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-ament-build/package.nix b/pkgs/by-name/ca/cargo-ament-build/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "This cargo plugin is a wrapper around cargo build which installs build artifacts in a layout expected by ament and ROS 2 tools.";
> +    homepage = "https://github.com/Guelakais/cargo-ament-build/tree/main";

this is the wrong homepage
```suggestion
    homepage = "https://github.com/ros2-rust/cargo-ament-build/";
```
