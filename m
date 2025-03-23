From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paratest: unbreak, many other PHP derivations updated
Date: Sun, 23 Mar 2025 17:54:28 +0000
Message-ID: <392446.rc2009179689@nixpkgs.nixlore.dev>
In-Reply-To: <392446.rc2009169165@nixpkgs.nixlore.dev>
References: <392446@nixpkgs.nixlore.dev> <392446.rc2009169165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392446#discussion_r2009179689
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phel/package.nix b/pkgs/by-name/ph/phel/package.nix
> @@ -5,15 +5,15 @@
>    versionCheckHook,
>  }:
>  
> -php.buildComposerProject (finalAttrs: {
> +php.buildComposerProject2 (finalAttrs: {

It's on release-24.11 :)
