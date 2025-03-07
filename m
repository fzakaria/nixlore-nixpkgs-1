From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2-proxy: fix tests on go 1.24, go back to go 1.24
Date: Fri, 07 Mar 2025 22:17:25 +0000
Message-ID: <387996.rc1985783992@nixpkgs.nixlore.dev>
In-Reply-To: <387996.patch.9f156e0ec61a@nixpkgs.nixlore.dev>
References: <387996@nixpkgs.nixlore.dev> <387996.patch.9f156e0ec61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387996#discussion_r1985783992
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
> @@ -16,6 +15,10 @@ buildGo123Module rec {
>      rev = "v${version}";
>    };
>  
> +  patches = [
> +    ./fix-tests-go-1.24.diff

Have you tried submitting this patch to upstream?
