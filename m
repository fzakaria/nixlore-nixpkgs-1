From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: Link Puppeteer to Chromium
Date: Thu, 07 Dec 2023 04:46:42 +0000
Message-ID: <272592.rc1418338669@nixpkgs.nixlore.dev>
In-Reply-To: <272592.rc1418333399@nixpkgs.nixlore.dev>
References: <272592@nixpkgs.nixlore.dev> <272592.rc1418333399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272592#discussion_r1418338669
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-azure-login/package.nix b/pkgs/by-name/aw/aws-azure-login/package.nix
> @@ -1,13 +1,15 @@
> [...]
>  , fetchYarnDeps
>  , makeWrapper
>  , nodejs
> +, pkgs
>  , prefetch-yarn-deps
>  , yarn
>  }:
> -

Oh, that was just the auto-formatter.
