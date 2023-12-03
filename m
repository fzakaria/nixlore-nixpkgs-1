From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: base32 hash -> SRI formatted hash encoded with base64
Date: Sun, 03 Dec 2023 00:36:42 +0000
Message-ID: <271477.rc1412900695@nixpkgs.nixlore.dev>
In-Reply-To: <271477.rc1412900005@nixpkgs.nixlore.dev>
References: <271477@nixpkgs.nixlore.dev> <271477.rc1412900005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271477#discussion_r1412900695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -451,15 +451,15 @@ Preferred source hash type is sha256. There are several ways to get it.
>  
>  3. Upstream provided hash: use it when upstream provides `sha256` or `sha512` (when upstream provides `md5`, don't use it, compute `sha256` instead).
>  
> -    A little nuance is that `nix-prefetch-*` tools produce hash encoded with `base32`, but upstream usually provides hexadecimal (`base16`) encoding. Fetchers understand both formats. Nixpkgs does not standardize on any one format.
> +    A little nuance is that `nix-prefetch-*` tools produce an SRI formated hash encoded with `base64`, but upstream usually provides hexadecimal (`base16`) encoding. Fetchers understand both formats. Nixpkgs does not standardize on any one format.

thanks, i misread and was using the output from nix-prefetch-github as my guide. this change makes no sense as is then.
