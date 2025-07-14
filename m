From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Mon, 14 Jul 2025 09:07:43 +0000
Message-ID: <424180.rc2204305748@nixpkgs.nixlore.dev>
In-Reply-To: <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev> <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#discussion_r2204305748
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -90,8 +90,6 @@ let
>        pname,
>        meta,
>        buildInputs ? [ ],
> -      everythingFile ? "./Everything.agda",
> -      includePaths ? [ ],

Is `includePaths` also not necessary anymore? I guess this information is in the `.agda-lib` file?
