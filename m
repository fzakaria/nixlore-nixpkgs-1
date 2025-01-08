From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refine: init at 0.4.0
Date: Wed, 08 Jan 2025 17:04:23 +0000
Message-ID: <370574.rc1907517118@nixpkgs.nixlore.dev>
In-Reply-To: <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
References: <370574@nixpkgs.nixlore.dev> <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370574#discussion_r1907517118
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  appstream,
> +  gtk4,
> +  glib,
> +}:
> +
> +let
> +  libadwaita' = libadwaita.overrideAttrs (
> +    finalAttrs: oldAttrs: {

```suggestion
    oldAttrs: {
```
Nitpick, but realized we don't this since we aren't re-using any variables we have overriden
