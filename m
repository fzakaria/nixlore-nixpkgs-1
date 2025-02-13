From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mount-zip: 1.0.15 -> 1.6
Date: Thu, 13 Feb 2025 17:28:48 +0000
Message-ID: <373348.rc1954931387@nixpkgs.nixlore.dev>
In-Reply-To: <373348.rc1954911710@nixpkgs.nixlore.dev>
References: <373348@nixpkgs.nixlore.dev> <373348.rc1954911710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373348#discussion_r1954931387
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mount-zip/package.nix b/pkgs/by-name/mo/mount-zip/package.nix
> @@ -35,19 +35,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    license = licenses.gpl3;
> -    maintainers = with maintainers; [ arti5an ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [
> +      arti5an
> +      progrm_jarvis
> +    ];

Good catch, I've separated this into a separate commit
