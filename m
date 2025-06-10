From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proxsuite: 0.6.7 -> 0.7.2, aligator: 0.12.0 -> 0.13.0, jrl-cmakemodules: 0-unstable-2025-01-29 -> 0-unstable-2025-05-21
Date: Tue, 10 Jun 2025 15:04:43 +0000
Message-ID: <403612.rc2138150691@nixpkgs.nixlore.dev>
In-Reply-To: <403612.rc2138094446@nixpkgs.nixlore.dev>
References: <403612@nixpkgs.nixlore.dev> <403612.rc2138094446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403612#discussion_r2138150691
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
> @@ -7,12 +7,12 @@
> [...]
> +  version = "0-unstable-2025-05-21";
>  
>    src = fetchFromGitHub {
>      owner = "jrl-umi3218";
>      repo = "jrl-cmakemodules";
> -    rev = "2ede15d1cb9d66401ba96788444ad64c44ffccd8";
> +    rev = "3632eb9ed43e29d7acbc5b35d30c9b2aee801702";
>      hash = "sha256-0o5DKt9BxZlAYTHp/BjzF6eJRP/d6lVlaV5P4xlzKnA=";

Hum, got it, it was updated twice.
But we are not ready for the second update, it breaks everything downstream
