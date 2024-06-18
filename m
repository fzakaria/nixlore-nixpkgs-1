From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.0 (fix build and outdated electron)
Date: Tue, 18 Jun 2024 06:08:51 +0000
Message-ID: <320554.rc1643865954@nixpkgs.nixlore.dev>
In-Reply-To: <320554.rc1643070186@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev> <320554.rc1643070186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554#discussion_r1643865954
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -76,10 +76,6 @@ buildNpmPackage rec {
>      VERSION_INFO_GIT_REF = src.rev;
>    };
>  
> -  preBuild = ''
> -    rm -r node_modules/deltachat-node/node/prebuilds

I couldn't find any. I haven't checked all the files but no suspicious big files. I don't know what "using deltachat-rpc-server" means in this context. I was able to start deltachat-desktop on my system and it was showing messages.
