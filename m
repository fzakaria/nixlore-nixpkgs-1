From: "Saeverix" <Saeverix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.12.1 -> 2025.1.1
Date: Sat, 18 Jan 2025 20:55:18 +0000
Message-ID: <374021.rc1921160537@nixpkgs.nixlore.dev>
In-Reply-To: <374021.rc1921059281@nixpkgs.nixlore.dev>
References: <374021@nixpkgs.nixlore.dev> <374021.rc1921059281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374021#discussion_r1921160537
X-GitHub-Login: Saeverix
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

I assume when you say "keep it alphabetized", there is a rule for `lib` being an exception and always on top?
