From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macos-instantview: init
Date: Tue, 11 Mar 2025 23:22:42 +0000
Message-ID: <388324.rc1990279768@nixpkgs.nixlore.dev>
In-Reply-To: <388324.patch.66231b510861@nixpkgs.nixlore.dev>
References: <388324@nixpkgs.nixlore.dev> <388324.patch.66231b510861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388324#discussion_r1990279768
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macos-instantview/package.nix b/pkgs/by-name/ma/macos-instantview/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = {
> +    platforms = lib.platforms.darwin;
> +    description = "SM76x driver: InstantView™ Enables USB Docking Station to Plugin-and-display! Enlarge Your Screen to Learn / Work from Home!";
> +    homepage = "https://www.siliconmotion.com/events/instantview/";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ aspauldingcode ];

please set `sourceProvenance`
