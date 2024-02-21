From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hypridle: init at 0.1.0, hyprlang: 0.3.2 -> 0.4.0
Date: Wed, 21 Feb 2024 16:58:32 +0000
Message-ID: <289630.rc1497931417@nixpkgs.nixlore.dev>
In-Reply-To: <289630.rc1496823395@nixpkgs.nixlore.dev>
References: <289630@nixpkgs.nixlore.dev> <289630.rc1496823395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289630#discussion_r1497931417
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypridle/package.nix b/pkgs/by-name/hy/hypridle/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = {
> +    description = "Hyprland's idle daemon";
> +    homepage = "https://github.com/hyprwm/hypridle";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ iogamaster ];
> +    mainProgram = "hypridle";
> +    inherit (wayland.meta) platforms;

It's better to have it like this. Literally 5 mins ago some issues were closed about hyprland, xdph and hyprlock not building on 32-bit architectures.
