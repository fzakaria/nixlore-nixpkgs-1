From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netatalk: 3.1.19 -> 4.1.1
Date: Sun, 26 Jan 2025 21:39:12 +0000
Message-ID: <375412.rc1929877589@nixpkgs.nixlore.dev>
In-Reply-To: <375412.patch.d6ac52440b52@nixpkgs.nixlore.dev>
References: <375412@nixpkgs.nixlore.dev> <375412.patch.d6ac52440b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375412#discussion_r1929877589
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
> @@ -47,26 +51,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      pam
> +    cracklib
> +    cups
> +    libtirpc
> +    openldap
> +    glib
> +    dbus
> +    cracklib

```suggestion
```
Included twice
