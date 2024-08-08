From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Thu, 08 Aug 2024 16:14:40 +0000
Message-ID: <333086.rc1709856062@nixpkgs.nixlore.dev>
In-Reply-To: <333086.rc1709728661@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev> <333086.rc1709728661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#discussion_r1709856062
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -1,136 +1,155 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "quodlibet";
>      repo = "quodlibet";
> -    rev = "refs/tags/release-${version}";
> -    hash = "sha256-dkO/CFN7Dk72xhtmcSDcwUciOPMeEjQS2mch+jSfiII=";
> +    rev = "3dcf31dfc8db9806d1f73a47fdabc950d35ded1d";
> +    hash = "sha256-8qWuxTvMF6ksDkbZ6wRLPCJK1cSqgGMPac/ht6qVpnA=";

sure
