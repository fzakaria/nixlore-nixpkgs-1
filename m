From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stravaweblib: init at 0.0.8
Date: Sun, 27 Oct 2024 12:53:18 +0000
Message-ID: <350041.rc1818083713@nixpkgs.nixlore.dev>
In-Reply-To: <350041.rc1818077916@nixpkgs.nixlore.dev>
References: <350041@nixpkgs.nixlore.dev> <350041.rc1818077916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350041#discussion_r1818083713
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  arrow,

> Fixed in [f12a377](https://github.com/NixOS/nixpkgs/commit/f12a3771ac270d1abb197936232061ddb0129301)
> 
> Thanks for the tip about nixd :) Maybe we should have a CI check testing such cases?

I think I once saw a discourse post saying that similarly to how checking whether files are formatted in CI, people want to get such diagnostics as well, but I can't find a link to such a post / comment.
