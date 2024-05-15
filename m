From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wafHook: don't add cross compilation flags
Date: Wed, 15 May 2024 16:46:40 +0000
Message-ID: <310377.rc1601961066@nixpkgs.nixlore.dev>
In-Reply-To: <310377.rc1601940027@nixpkgs.nixlore.dev>
References: <310377@nixpkgs.nixlore.dev> <310377.rc1601940027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310377#discussion_r1601961066
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -20,10 +20,6 @@ If `wafPath` doesn't exist, then `wafHook` will copy the `waf` provided from Nix
>  
>  Controls the flags passed to waf tool during build and install phases. For settings specific to build or install phases, use `wafBuildFlags` or `wafInstallFlags` respectively.
>  
> -#### `dontAddWafCrossFlags` {#dont-add-waf-cross-flags}

Could do, but we don't have release notes for 24.11 yet.  I think that gets created as part of the release management process.
