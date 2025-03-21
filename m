From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-preview: init at 6.4.0, xreader: enable introspection
Date: Fri, 21 Mar 2025 13:35:57 +0000
Message-ID: <391701.rc2007595042@nixpkgs.nixlore.dev>
In-Reply-To: <391701.rc2006722583@nixpkgs.nixlore.dev>
References: <391701@nixpkgs.nixlore.dev> <391701.rc2006722583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391701#discussion_r2007595042
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemo-preview/package.nix b/pkgs/by-name/ne/nemo-preview/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    meson
> +    pkg-config
> +    glib
> +    ninja
> +    (pkgs.xreader.overrideAttrs (
> +      finalAttrs: previousAttrs: {
> +        mesonFlags = previousAttrs.mesonFlags ++ [
> +          "-Dintrospection=true"

Its not uncommon to update multiple packages in a pr if the changes are connected. Or do you just want this merged quickly?
