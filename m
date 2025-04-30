From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Wed, 30 Apr 2025 08:33:05 +0000
Message-ID: <402320.rc2068164476@nixpkgs.nixlore.dev>
In-Reply-To: <402320.rc2068107448@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev> <402320.rc2068107448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#discussion_r2068164476
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitSetupHook/gitSetupHook.sh b/pkgs/by-name/gi/gitSetupHook/gitSetupHook.sh
> @@ -0,0 +1,9 @@
> +# shellcheck shell=bash
> +# This script is a hook that sets up a minimal git configuration
> +
> +gitSetup () {
> +    @gitMinimal@ config --global user.name GitSetupHook
> +    @gitMinimal@ config --global user.email gitSetupHook@example.com

Good idea, TIL !
