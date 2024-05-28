From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbqn: migrate to by-name
Date: Tue, 28 May 2024 11:22:05 +0000
Message-ID: <314612.rc1617050638@nixpkgs.nixlore.dev>
In-Reply-To: <314612.patch.2dff3f06104e@nixpkgs.nixlore.dev>
References: <314612@nixpkgs.nixlore.dev> <314612.patch.2dff3f06104e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314612#discussion_r1617050638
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

Assuming this was a deliberate change, it should be documented (incl. its motivation) possibly just as a separate commit.
