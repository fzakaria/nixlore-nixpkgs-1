From: "lukeflo" <lukeflo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bibiman: init at 0.11.0
Date: Sat, 08 Mar 2025 17:36:45 +0000
Message-ID: <387542.rc1986122365@nixpkgs.nixlore.dev>
In-Reply-To: <387542.rc1985113801@nixpkgs.nixlore.dev>
References: <387542@nixpkgs.nixlore.dev> <387542.rc1985113801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387542#discussion_r1986122365
X-GitHub-Login: lukeflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A TUI for fast and simple interacting with your BibLaTeX database";
> +    homepage = "https://codeberg.org/lukeflo/bibiman";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ clementpoiret ];
> +    mainProgram = "bibiman";
> +    platforms = platforms.x86_64;

Hi, I'm the owner/maintainer of `bibiman`. Don't have any experience with NixOS, but have an open PR for Void package manager where it successfully builds for x86_64, x86_64_musl, aarch_64, aarch_64_musl, i686, armv6l-musl, and armv7l. Hope that helps
