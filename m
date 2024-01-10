From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-cli: 0.41.0 -> 2.0.6
Date: Wed, 10 Jan 2024 12:30:43 +0000
Message-ID: <279832.rc1447324010@nixpkgs.nixlore.dev>
In-Reply-To: <279832.patch.e9a0f9b484bd@nixpkgs.nixlore.dev>
References: <279832@nixpkgs.nixlore.dev> <279832.patch.e9a0f9b484bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279832#discussion_r1447324010
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/immich-cli/default.nix b/pkgs/tools/misc/immich-cli/default.nix
> @@ -2,26 +2,30 @@
>  , buildNpmPackage
>  , fetchFromGitHub
>  }:
> -

Why remove this line?
