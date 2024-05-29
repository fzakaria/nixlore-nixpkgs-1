From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbqn: migrate to by-name
Date: Wed, 29 May 2024 06:54:52 +0000
Message-ID: <314612.rc1618302980@nixpkgs.nixlore.dev>
In-Reply-To: <314612.rc1617050638@nixpkgs.nixlore.dev>
References: <314612@nixpkgs.nixlore.dev> <314612.rc1617050638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314612#discussion_r1618302980
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbqn/package.nix b/pkgs/by-name/db/dbqn/package.nix
> @@ -3,7 +3,7 @@
>  , fetchFromGitHub
>  , jdk
>  , makeWrapper
> -, buildNativeImage ? true
> +, buildNativeImage ? false

Yeah, I meant literally have a commit stating why this was changed.  Having it all in the same one works as well, I guess
