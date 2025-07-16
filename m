From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: refactor (make it available as both a python package and an application)
Date: Wed, 16 Jul 2025 03:24:26 +0000
Message-ID: <373160.rc2209127821@nixpkgs.nixlore.dev>
In-Reply-To: <373160.patch.152d84824001@nixpkgs.nixlore.dev>
References: <373160@nixpkgs.nixlore.dev> <373160.patch.152d84824001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373160#discussion_r2209127821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
> @@ -0,0 +1,199 @@
> +{
> +  lib,
> +  stdenv,
> +  python312,

Not okay inside `python3Packages`!
