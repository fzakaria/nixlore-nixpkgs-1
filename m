From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler-no-sync: fix backport labelling
Date: Sat, 01 Feb 2025 16:19:22 +0000
Message-ID: <378567.rc1938300668@nixpkgs.nixlore.dev>
In-Reply-To: <378567.rc1938300147@nixpkgs.nixlore.dev>
References: <378567@nixpkgs.nixlore.dev> <378567.rc1938300147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378567#discussion_r1938300668
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
> @@ -1,13 +1,12 @@
> [...]
>  
> -"backport: release-24.11":
> +"backport release-24.11":
>    - any:
>      - changed-files:
>        - any-glob-to-any-file:
>          - .github/workflows/*
>          - ci/**/*

Hehe, nice approach. Will update this PR to make this a quick fix with that, we can still discuss whether moving the owners file might be viable.
