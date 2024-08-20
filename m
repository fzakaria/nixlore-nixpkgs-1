From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjj: init at 0.3.1
Date: Tue, 20 Aug 2024 17:18:37 +0000
Message-ID: <335980.rc1723681228@nixpkgs.nixlore.dev>
In-Reply-To: <335980.patch.c6dccbcd780b@nixpkgs.nixlore.dev>
References: <335980@nixpkgs.nixlore.dev> <335980.patch.c6dccbcd780b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335980#discussion_r1723681228
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  nativeCheckInputs = [
> +    binutils-unwrapped
> +    jujutsu
> +  ];
> +
> +  meta = with lib; {

issue: 

- [x] add `meta.platforms`.
