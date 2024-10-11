From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Fri, 11 Oct 2024 06:53:49 +0000
Message-ID: <345611.rc1796503557@nixpkgs.nixlore.dev>
In-Reply-To: <345611.patch.ccec93c1c748@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.patch.ccec93c1c748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1796503557
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/skytemple/default.nix b/pkgs/applications/misc/skytemple/default.nix
> @@ -25,10 +25,10 @@ python3Packages.buildPythonApplication rec {
>    buildInputs = [
>      gtk3
>      gtksourceview4
> -    # webkitgtk is used for rendering interactive statistics graph which
> +    # webkitgtk_4_0 is used for rendering interactive statistics graph which

Here too.
