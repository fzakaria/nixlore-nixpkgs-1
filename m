From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.hanabi: init at 0-unstable-2024-12-01
Date: Fri, 03 Jan 2025 06:38:30 +0000
Message-ID: <366915.rc1901505797@nixpkgs.nixlore.dev>
In-Reply-To: <366915.patch.334649c6efc9@nixpkgs.nixlore.dev>
References: <366915@nixpkgs.nixlore.dev> <366915.patch.334649c6efc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366915#discussion_r1901505797
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/hanabi/default.nix b/pkgs/desktops/gnome/extensions/hanabi/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pname = "gnome-shell-extension-hanabi";
> +  version = "0-unstable-2024-12-01";
> +
> +  src = fetchFromGitHub {
> +    owner = "jeffshee";
> +    repo = "gnome-ext-hanabi";
> +    rev = "3ed1e3c4e6a533d3f8e5bf38fbf994e6d134f473";

According to [README](https://github.com/jeffshee/gnome-ext-hanabi?tab=readme-ov-file#installation), GNOME 47 support is in a separate branch. If a non-main branch is used, it should be mentioned in a comment next to `rev`.
