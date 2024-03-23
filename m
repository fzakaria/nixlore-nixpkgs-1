From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-sddm: init at 1.0.0
Date: Sat, 23 Mar 2024 17:32:01 +0000
Message-ID: <296682.rc1536666365@nixpkgs.nixlore.dev>
In-Reply-To: <296682.rc1536663244@nixpkgs.nixlore.dev>
References: <296682@nixpkgs.nixlore.dev> <296682.rc1536663244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296682#discussion_r1536666365
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-sddm/default.nix b/pkgs/data/themes/catppuccin-sddm/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  font ? "Noto Sans",
> +  fontSize ? "9",
> +  background ? null,
> +  loginBackground ? false,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "catppuccin-sddm";
> +  version = "main-2024-03-17";

Updated to 1.0.0, thank you for pointing this out.
