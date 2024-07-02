From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magnetic-catppuccin-gtk: init at 0-unstable-2024-06-27
Date: Tue, 02 Jul 2024 17:20:50 +0000
Message-ID: <323898.rc1662904611@nixpkgs.nixlore.dev>
In-Reply-To: <323898.rc1662817246@nixpkgs.nixlore.dev>
References: <323898@nixpkgs.nixlore.dev> <323898.rc1662817246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323898#discussion_r1662904611
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-gtk-theme/package.nix b/pkgs/by-name/ca/catppuccin-gtk-theme/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  size ? "standard",
> +}: let
> +  validAccents = ["default" "purple" "pink" "red" "orange" "yellow" "green" "teal" "grey"];
> +  validShades = ["light" "dark"];
> +  validSizes = ["standard" "compact"];
> +
> +  single = x: lib.optional (x != null) x;
> +  pname = "Catppuccin";

i got the magnetic from the readme since its based of some `magnetic` gtk theme https://github.com/Fausto-Korpsvart/Catppuccin-GTK-Theme/blob/0bd2869e7f0fdb36c720a4fb873d4fed361b0606/README.md?plain=1#L11

> rename them all to `magnetic-x-gtk`

I don't think it's that important, this is just because of the name clash and keeping them seperated.
