From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add mdDoc back in to provide proper warning; set explicit timeline for removal
Date: Mon, 15 Apr 2024 17:43:28 +0000
Message-ID: <304277.rc1566220060@nixpkgs.nixlore.dev>
In-Reply-To: <304277.rc1566081372@nixpkgs.nixlore.dev>
References: <304277@nixpkgs.nixlore.dev> <304277.rc1566081372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304277#discussion_r1566220060
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -146,7 +146,7 @@ let
>        scrubOptionValue literalExpression literalExample
>        showOption showOptionWithDefLocs showFiles
>        unknownModule mkOption mkPackageOption mkPackageOptionMD
> -      literalMD;

Thanks for catching. Double-checked now that both forms of mdDoc still work.
