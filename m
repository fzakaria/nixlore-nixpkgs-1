From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.10.4 -> 0.11.0
Date: Mon, 16 Sep 2024 08:56:47 +0000
Message-ID: <341520.rc1760771218@nixpkgs.nixlore.dev>
In-Reply-To: <341520.patch.69b6ec0894d0@nixpkgs.nixlore.dev>
References: <341520@nixpkgs.nixlore.dev> <341520.patch.69b6ec0894d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341520#discussion_r1760771218
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -3,46 +3,55 @@
> [...]
> -  wayland-scanner,
>    wireplumber,
> -  wrapGAppsHook3,
> +  pipewire,
> +  libinotify-kqueue,
> +
> +  # nativeCheckInputs
> +  catch2_3,

No need to change the order, we can see what are in nativeBuildInputs below, or in buildInputs.
stdenv and lib can stay at the top, keep/rearrange the rest in alphabetical order.
