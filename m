From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueutil: use the new apple-sdk
Date: Fri, 01 Nov 2024 01:35:18 +0000
Message-ID: <352660.rc1825336170@nixpkgs.nixlore.dev>
In-Reply-To: <352660.rc1825040256@nixpkgs.nixlore.dev>
References: <352660@nixpkgs.nixlore.dev> <352660.rc1825040256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352660#discussion_r1825336170
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blueutil/package.nix b/pkgs/by-name/bl/blueutil/package.nix
> @@ -22,8 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    buildInputs = [
> -    Foundation
> -    IOBluetooth
> +    apple-sdk

Done on the latest push.

Thanks for the explanation.

I read through https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/platform-notes.chapter.md, but didn't found this information, I think we should add this explicitly to the doc.
