From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqruff: 0.40.0 -> 0.44.0
Date: Fri, 11 Dec 2026 21:52:21 +0000
Message-ID: <599639.rc4894400910@nixpkgs.nixlore.dev>
In-Reply-To: <599639.rc4863393218@nixpkgs.nixlore.dev>
References: <599639@nixpkgs.nixlore.dev> <599639.rc4863393218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599639#discussion_r4894400910
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
> @@ -2,46 +2,30 @@
> [...]
> -    hash = "sha256-8BMEqeh4wxRtZ1Pggd+kGWJyVT3oXCOcTGmhcxtBNRQ=";
> +    hash = "sha256-TVdhlgwtgcOeDMkOOrDBp462ytw1qsrcrrSSJMwz3Nw=";
>    };
>  
> -  cargoHash = "sha256-BLNvVxSIfoEeaYa8FcQKd+dWd7Sed+aBOh3MW2xIOsM=";
> +  cargoHash = "sha256-LkTOl9Rmhm+oIiHoGBUYufou5csF83O81zJr8U8kPnI=";
> +
> +  env = {

Whoops, missed that. Deleted.
