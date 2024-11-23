From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: fix wrong mainProgram; remove unused inputs
Date: Sat, 23 Nov 2024 14:08:54 +0000
Message-ID: <354680.rc1855200503@nixpkgs.nixlore.dev>
In-Reply-To: <354680.rc1855157423@nixpkgs.nixlore.dev>
References: <354680@nixpkgs.nixlore.dev> <354680.rc1855157423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354680#discussion_r1855200503
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -192,9 +190,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      homepage = "https://www.cyrusimap.org";
> +    changelog = "";

Fixed.
