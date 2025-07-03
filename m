From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 14:38:00 +0000
Message-ID: <422096.rc2182963323@nixpkgs.nixlore.dev>
In-Reply-To: <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev> <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096#discussion_r2182963323
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  # Metadata for the package
> +  meta = with lib; {
> +    description = "A Waybar module for displaying song lyrics";
> +    homepage = "https://github.com/Nadim147c/waybar-lyric";
> +    license = licenses.gpl3;
> +    mainProgram = "waybar-lyric";
> +    maintainers = with maintainers; [ ];

Please add yourself to the maintainer list in a separate commit, and then include it here.
