From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gnome-,}resources: merge, fix up
Date: Sun, 10 Dec 2023 20:22:37 +0000
Message-ID: <273374.rc1421810750@nixpkgs.nixlore.dev>
In-Reply-To: <273374.rc1421800013@nixpkgs.nixlore.dev>
References: <273374@nixpkgs.nixlore.dev> <273374.rc1421800013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273374#discussion_r1421810750
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -48,8 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
>      glib
>      gtk4
>      libadwaita
> +    dmidecode
> +    util-linux
>    ];

That's why they're in buildInputs - they are needed at run-time.
