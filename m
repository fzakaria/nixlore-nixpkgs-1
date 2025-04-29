From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: add backport label for automatic browser updates
Date: Tue, 29 Apr 2025 07:08:08 +0000
Message-ID: <402304.rc2065664086@nixpkgs.nixlore.dev>
In-Reply-To: <402304.rc2065154679@nixpkgs.nixlore.dev>
References: <402304@nixpkgs.nixlore.dev> <402304.rc2065154679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402304#discussion_r2065664086
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
> @@ -7,6 +7,35 @@
>        - any-glob-to-any-file:
>          - .github/workflows/*
>          - ci/**/*.*
> +  - all:

No, I want `all`. I want a PR that is (1) created by r-ryantm **and** (2) touching a browser, to be automatically labelled for backport.

If we used `any` here, then all PRs from r-ryantm to any package would be labelled. And every change to every browser package from anyone, too. That's way too much, right?
