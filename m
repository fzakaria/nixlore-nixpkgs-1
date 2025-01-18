From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.12.1 -> 2025.1.1
Date: Sat, 18 Jan 2025 12:51:07 +0000
Message-ID: <374021.rc1921059281@nixpkgs.nixlore.dev>
In-Reply-To: <374021.patch.23c1d61b2b23@nixpkgs.nixlore.dev>
References: <374021@nixpkgs.nixlore.dev> <374021.patch.23c1d61b2b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374021#discussion_r1921059281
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

Please keep this list alphabetized.

Additionally, I don’t think `oo7` is needed at all (based on [the upstream change](https://github.com/bitwarden/clients/commit/80a898bd8c7ca14cd7e9d61723342ff1b92d4be9)) since it’s a Cargo dep and gets fetched that way.
