From: "Lite5h4dow" <Lite5h4dow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Mon, 24 Mar 2025 22:07:40 +0000
Message-ID: <390235.rc2010989646@nixpkgs.nixlore.dev>
In-Reply-To: <390235.rc2010975587@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev> <390235.rc2010975587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#discussion_r2010989646
X-GitHub-Login: Lite5h4dow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytermusic/package.nix b/pkgs/by-name/yt/ytermusic/package.nix
> @@ -16,17 +16,12 @@ rustPlatform.buildRustPackage rec {
>      owner = "ccgauche";
>      repo = "ytermusic";
>      rev = "beta-${version}";
> -    hash = "sha256-nu/vedQNs5TgCG1v5qwwDTnFTyXCS2KnLVrnEhCtzCs=";

gotcha, thanks
