From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Thu, 29 Aug 2024 15:27:42 +0000
Message-ID: <335277.rc1736495652@nixpkgs.nixlore.dev>
In-Reply-To: <335277.rc1736441391@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.rc1736441391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1736495652
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/xyproto/tinyxxd";
> +    description = "Drop-in replacement and standalone version of the hex dump utility that comes with ViM";
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.gpl2Only
> +    ];

I'll do that edit.
