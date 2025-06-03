From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ted: enable on darwin
Date: Tue, 03 Jun 2025 01:47:18 +0000
Message-ID: <413439.rc2122444232@nixpkgs.nixlore.dev>
In-Reply-To: <413439.patch.86710a779c0c@nixpkgs.nixlore.dev>
References: <413439@nixpkgs.nixlore.dev> <413439.patch.86710a779c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413439#discussion_r2122444232
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/ted/package.nix b/pkgs/by-name/te/ted/package.nix
> @@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "http://ftp.nluug.nl/pub/editors/${pname}/${pname}-${version}.src.tar.gz";
> -    sha256 = "0v1ipynyjklb3chd1vq26a21sjjg66sir57gi2kkrbwnpk195a9z";
> +    hash = "0v1ipynyjklb3chd1vq26a21sjjg66sir57gi2kkrbwnpk195a9z";

that's not a valid nar hash as far as i can see
