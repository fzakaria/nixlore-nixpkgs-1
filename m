From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcm2niix: 1.0.20211006 -> 1.0.20230411
Date: Wed, 07 Feb 2024 17:39:25 +0000
Message-ID: <286906.rc1481854457@nixpkgs.nixlore.dev>
In-Reply-To: <286906.patch.18eeabfe7380@nixpkgs.nixlore.dev>
References: <286906@nixpkgs.nixlore.dev> <286906.patch.18eeabfe7380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286906#discussion_r1481854457
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/dont-fetch-external-libs.patch b/pkgs/applications/science/biology/dcm2niix/dont-fetch-external-libs.patch
> @@ -6,7 +6,7 @@ index 9f064eb..fe74df5 100644
>  -set(CLOUDFLARE_BRANCH gcc.amd64) # Cloudflare zlib branch
>  -
>   ExternalProject_Add(zlib
> --    GIT_REPOSITORY "${git_protocol}://github.com/ningfei/zlib.git"
> +-    GIT_REPOSITORY "https://github.com/ningfei/zlib.git"
>  -    GIT_TAG "${CLOUDFLARE_BRANCH}"
>  +    URL file://@cloudflareZlib@

How did these changes end up in the diff? It looks like I already made some of these changes back in #165477.
