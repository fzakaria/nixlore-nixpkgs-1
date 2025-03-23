From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paratest: unbreak, many other PHP derivations updated
Date: Sun, 23 Mar 2025 17:11:48 +0000
Message-ID: <392446.rc2009169165@nixpkgs.nixlore.dev>
In-Reply-To: <392446.patch.f541d2225a73@nixpkgs.nixlore.dev>
References: <392446@nixpkgs.nixlore.dev> <392446.patch.f541d2225a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392446#discussion_r2009169165
X-GitHub-Login: piotrkwiecinski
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

Good catch. I thought I moved all of them.
