From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Tue, 29 Oct 2024 18:44:32 +0000
Message-ID: <349469.rc1821369737@nixpkgs.nixlore.dev>
In-Reply-To: <349469.rc1821125586@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.rc1821125586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1821369737
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -196,28 +192,7 @@ let
>      };
>    });
>  
> -  browsers-mac = stdenv.mkDerivation {

> The reason is that we don't really have enough real-world testing for users on different darwin 

we use it on darwin aarch64 so I considered it covered and ready to fix problem reports asap, x86 doesn't work anyway because of https://github.com/NixOS/nixpkgs/issues/267894
