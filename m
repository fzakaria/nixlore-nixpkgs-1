From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftricks: init at 0.4.1
Date: Sun, 02 Feb 2025 19:06:39 +0000
Message-ID: <378896.rc1938556580@nixpkgs.nixlore.dev>
In-Reply-To: <378896.patch.a7493a6a7c86@nixpkgs.nixlore.dev>
References: <378896@nixpkgs.nixlore.dev> <378896.patch.a7493a6a7c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378896#discussion_r1938556580
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftricks/package.nix b/pkgs/by-name/pd/pdftricks/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = {
> +    description = "Simple, efficient application for small manipulations in PDF files using Ghostscript";
> +    homepage = "https://github.com/muriloventuroso/pdftricks";
> +    changelog = "https://github.com/muriloventuroso/pdftricks/releases";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ theobori ];
> +    platforms = lib.platforms.unix;

I think this package only works on linux.

(`pantheon.granite` only supports `lib.platforms.linux`)
