From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Sat, 22 Mar 2025 14:15:37 +0000
Message-ID: <391729.rc2008781476@nixpkgs.nixlore.dev>
In-Reply-To: <391729.rc2008764583@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev> <391729.rc2008764583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#discussion_r2008781476
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +      gpl3Plus
> +      publicDomain
> +    ];
> +    maintainers = with lib.maintainers; [
> +      qbisi
> +    ];
> +    # Programs/TeXAndFriends/Knuth/mf/mf.p ! Sorry, stack capacity exceeded. (l.45895)
> +    broken = stdenv.hostPlatform.isDarwin;

just want to leave some info for those who want to package miktex on macos
