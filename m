From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimdall: Bring back the other platforms
Date: Thu, 15 May 2025 21:25:31 +0000
Message-ID: <407464.rc2091981956@nixpkgs.nixlore.dev>
In-Reply-To: <407464.r2845000939@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev> <407464.r2845000939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464#discussion_r2091981956
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/heimdall/default.nix b/pkgs/tools/misc/heimdall/default.nix
> @@ -51,17 +49,16 @@ mkDerivation rec {
> [...]
>      '';
>  
>    meta = with lib; {
>      broken = stdenv.hostPlatform.isDarwin;
> -    homepage = "http://www.glassechidna.com.au/products/heimdall/";
>      description = "Cross-platform tool suite to flash firmware onto Samsung Galaxy S devices";
>      license = licenses.mit;
>      maintainers = with maintainers; [ peterhoeg ];

The original maintainer (probably) last touched this package 8 years ago. Given that I consider this more of a removal and readd in one step, should I add myself here?
