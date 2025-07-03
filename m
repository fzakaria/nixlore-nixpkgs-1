From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 15:09:03 +0000
Message-ID: <422096.rc2183035935@nixpkgs.nixlore.dev>
In-Reply-To: <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev> <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096#discussion_r2183035935
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # Disable tests
> +  doCheck = false;
> +
> +  # Metadata for the package
> +  meta = with lib; {
> +    description = "A Waybar module for displaying song lyrics";
> +    homepage = "https://github.com/Nadim147c/waybar-lyric";
> +    license = licenses.gpl3;

This is wrong, the license is [AGPL 3.0](https://github.com/Nadim147c/waybar-lyric/blob/main/LICENSE) and not GPL 3.0.
