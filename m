From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprsome: init at 0.1.12
Date: Thu, 31 Oct 2024 19:31:22 +0000
Message-ID: <352677.rc1825068875@nixpkgs.nixlore.dev>
In-Reply-To: <352677.patch.e101d57e4448@nixpkgs.nixlore.dev>
References: <352677@nixpkgs.nixlore.dev> <352677.patch.e101d57e4448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352677#discussion_r1825068875
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprsome/package.nix b/pkgs/by-name/hy/hyprsome/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-JiOV9c23yOhaVW2NHgs8rjM8l9qt181Tigf5sCnPep8=";
> +  };
> +
> +  cargoHash = "sha256-OVtfoTcohMLBV+W0wbKtAxfnmjFGUJbs70nLts39g+U=";
> +
> +  meta = with lib; {
> +    description = "Awesome-like workspaces for Hyprland";
> +    homepage = "https://crates.io/crates/hyprsome";

I would expect a `homepage` has a link to the source code?
