From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wafHook: don't add cross compilation flags
Date: Wed, 15 May 2024 16:28:52 +0000
Message-ID: <310377.rc1601940027@nixpkgs.nixlore.dev>
In-Reply-To: <310377.patch.03e1099bc893@nixpkgs.nixlore.dev>
References: <310377@nixpkgs.nixlore.dev> <310377.patch.03e1099bc893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310377#discussion_r1601940027
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -20,10 +20,6 @@ If `wafPath` doesn't exist, then `wafHook` will copy the `waf` provided from Nix
>  
>  Controls the flags passed to waf tool during build and install phases. For settings specific to build or install phases, use `wafBuildFlags` or `wafInstallFlags` respectively.
>  
> -#### `dontAddWafCrossFlags` {#dont-add-waf-cross-flags}

Hum, since it changes the documentation, should we include a note on release logs?
