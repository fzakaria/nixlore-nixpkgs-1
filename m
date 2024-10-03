From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84.extensions.pcov: fix build
Date: Thu, 03 Oct 2024 15:02:06 +0000
Message-ID: <346182.rc1786396199@nixpkgs.nixlore.dev>
In-Reply-To: <346182.rc1786391723@nixpkgs.nixlore.dev>
References: <346182@nixpkgs.nixlore.dev> <346182.rc1786391723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346182#discussion_r1786396199
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/pcov/default.nix b/pkgs/development/php-packages/pcov/default.nix
> @@ -22,6 +22,10 @@ buildPecl {
>  
>    buildInputs = [ pcre2 ];
>  
> +  patches = [
> +    ./fix-php84.patch

done!
