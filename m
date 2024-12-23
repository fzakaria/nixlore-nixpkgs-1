From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 16:28:33 +0000
Message-ID: <367113.rc1895929584@nixpkgs.nixlore.dev>
In-Reply-To: <367113.rc1895927236@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev> <367113.rc1895927236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#discussion_r1895929584
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-qtutils/package.nix b/pkgs/by-name/hy/hyprland-qtutils/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  buildInputs = [
> +    aquamarine
> +    cairo
> +    hyprcursor
> +    hyprgraphics
> +    hyprlang
> +    hyprutils
> +    libinput

These dependencies are not even needed. Something went horribly wrong (I'm guessing hash reuse from Hyprland that confused Nix). I'll push a fix soon.
