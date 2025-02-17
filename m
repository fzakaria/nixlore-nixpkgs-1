From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drum-machine: init at 1.0.0
Date: Mon, 17 Feb 2025 21:30:20 +0000
Message-ID: <382492.rc1958789254@nixpkgs.nixlore.dev>
In-Reply-To: <382492.rc1958782520@nixpkgs.nixlore.dev>
References: <382492@nixpkgs.nixlore.dev> <382492.rc1958782520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382492#discussion_r1958789254
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drum-machine/package.nix b/pkgs/by-name/dr/drum-machine/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Modern and intuitive application for creating, playing, and managing drum patterns";
> +    homepage = "https://apps.gnome.org/DrumMachine";
> +    changelog = "https://github.com/Revisto/drum-machine/releases/tag/${src.tag}";

This can't happen when using a `rec`ursive scope, only with the `finalAttrs` fixed point
