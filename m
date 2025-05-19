From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimdall: Bring back the other platforms
Date: Mon, 19 May 2025 15:21:21 +0000
Message-ID: <407464.rc2095965536@nixpkgs.nixlore.dev>
In-Reply-To: <407464.rc2091981956@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev> <407464.rc2091981956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464#discussion_r2095965536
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

In that case it's already done, I just left this unresolved so that you notice it.

I think it was also the last thing that we need to adjust for this PR (unless you would like to be dropped/replaced from maintainers), so I would consider this ready for review/merge.

The remaining issues with regards to Windows support, PATH issues, etc. that have started to already be solved in #406611 should most likely rightfully be continued there so that everyone ends up with the correct attributions.
