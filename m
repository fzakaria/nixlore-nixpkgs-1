From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.wlrobs: mark aarch64-linux as supported
Date: Fri, 27 Jun 2025 04:21:30 +0000
Message-ID: <420422.rc2170734452@nixpkgs.nixlore.dev>
In-Reply-To: <420422.patch.6975e71bc80d@nixpkgs.nixlore.dev>
References: <420422@nixpkgs.nixlore.dev> <420422.patch.6975e71bc80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420422#discussion_r2170734452
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
> @@ -38,6 +38,9 @@ stdenv.mkDerivation {
>      homepage = "https://hg.sr.ht/~scoopta/wlrobs";
>      maintainers = with maintainers; [ grahamc ];
>      license = licenses.gpl3Plus;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];

Why this isn't a `platforms.linux` as it is built from source?
