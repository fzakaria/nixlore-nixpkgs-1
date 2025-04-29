From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: add backport label for automatic browser updates
Date: Tue, 29 Apr 2025 20:47:46 +0000
Message-ID: <402304.rc2067408359@nixpkgs.nixlore.dev>
In-Reply-To: <402304.rc2065154679@nixpkgs.nixlore.dev>
References: <402304@nixpkgs.nixlore.dev> <402304.rc2065154679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402304#discussion_r2067408359
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
> @@ -7,6 +7,35 @@
>        - any-glob-to-any-file:
>          - .github/workflows/*
>          - ci/**/*.*
> +  - all:

oh oops I read that as by r-ryantm and touching every browser, forgot about the `any-glob-to-any-file` part.
