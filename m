From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.12.1 -> 2025.1.1
Date: Sat, 18 Jan 2025 14:06:54 +0000
Message-ID: <374021.rc1921072559@nixpkgs.nixlore.dev>
In-Reply-To: <374021.rc1921059281@nixpkgs.nixlore.dev>
References: <374021@nixpkgs.nixlore.dev> <374021.rc1921059281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374021#discussion_r1921072559
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -3,13 +3,13 @@
> [...]
> +  electron_33,
>    fetchFromGitHub,
>    glib,
>    gnome-keyring,
>    gtk3,
>    jq,
> -  libsecret,
> +  oo7,

Yea `oo7` doesn’t output any libs, and bitwarden-desktop builds without it (and without `libsecret`), so please remove. As a result, `glib` and `gtk3` also can be removed.
