From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler-no-sync: fix backport labelling
Date: Sat, 01 Feb 2025 16:16:17 +0000
Message-ID: <378567.rc1938300147@nixpkgs.nixlore.dev>
In-Reply-To: <378567.patch.9c33953ba2f0@nixpkgs.nixlore.dev>
References: <378567@nixpkgs.nixlore.dev> <378567.patch.9c33953ba2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378567#discussion_r1938300147
X-GitHub-Login: FliegendeWurst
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

```suggestion
        - ci/**/*.*
```
This should exclude OWNERS too
