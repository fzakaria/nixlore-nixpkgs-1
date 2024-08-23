From: "xyproto" <xyproto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Fri, 23 Aug 2024 11:32:06 +0000
Message-ID: <335277.rc1728826740@nixpkgs.nixlore.dev>
In-Reply-To: <335277.rc1720508946@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.rc1720508946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1728826740
X-GitHub-Login: xyproto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $xxd/bin
> +    ln -s $out/bin/tinyxxd $xxd/bin/xxd
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/xyproto/tinyxxd";
> +    description = "Drop-in replacement and standalone version of the hex dump utility that comes with ViM";
> +    license = lib.licenses.gpl2;

Added credits.

The dual license from ViM is not 100% clear if GPL-2.0 is `GPL-2.0-only` or `GPL-2.0-or-later`.
