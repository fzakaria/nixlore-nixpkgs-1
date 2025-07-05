From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmath: init at 1.10.15
Date: Sat, 05 Jul 2025 20:16:48 +0000
Message-ID: <417018.rc2187666236@nixpkgs.nixlore.dev>
In-Reply-To: <417018.rc2187650795@nixpkgs.nixlore.dev>
References: <417018@nixpkgs.nixlore.dev> <417018.rc2187650795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417018#discussion_r2187666236
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmath/package.nix b/pkgs/by-name/lm/lmath/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    homepage = "https://lehtodigital.fi/lmath/";
> +    mainProgram = "lmath";
> +
> +    license = {
> +      fullName = "L'Math software license";
> +      url = "https://lehtodigital.fi/lmath/license/";
> +      free = false;
> +      redistributable = false;

https://lehtodigital-fi.translate.goog/lmath/license/?_x_tr_sl=auto&_x_tr_tl=en&_x_tr_hl=en-US

> Your rights
> 
> You may use the L'Math software personally (1) on your own device (2)
> 
> You can use L'Math to produce your own content
> 
> You can share your own creations with others
> Restrictions
> 
> You may not install L'Math on a school or company device.
> 
> You may not distribute⁽³⁾ L'Math program files without permission*
> 
> You may not use L'Math commercially or to make money.
> 
> You may not decrypt the L'Math program code*
> 
> You do not own L'Math or related files.

Ah ok, so they really mean no redistribution. In that case, maybe you want something like what's done in [Balatro](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/balatro/package.nix#L18). The file is non-free, there's no direct link to download, but you can add it to your Nix store, and then proceed with the Nix install.
