From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] splice.nix: inherit from lib
Date: Tue, 10 Sep 2024 18:28:01 +0000
Message-ID: <341067.rc1752502980@nixpkgs.nixlore.dev>
In-Reply-To: <341067.rc1752466481@nixpkgs.nixlore.dev>
References: <341067@nixpkgs.nixlore.dev> <341067.rc1752466481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341067#discussion_r1752502980
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -102,7 +116,7 @@ let
>      , pkgsHostTarget
>      , pkgsTargetTarget
>      } @ args:
> -    if actuallySplice then spliceReal args else pkgsHostTarget;
> +    if true then spliceReal args else pkgsHostTarget;

Makes total sense. I'm very interested in this (and similar) PRs!
