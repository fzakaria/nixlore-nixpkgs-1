From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Mon, 19 May 2025 07:00:04 +0000
Message-ID: <402320.rc2094977377@nixpkgs.nixlore.dev>
In-Reply-To: <402320.patch.05401247c609@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev> <402320.patch.05401247c609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#discussion_r2094977377
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitSetupHook/gitSetupHook.sh b/pkgs/by-name/gi/gitSetupHook/gitSetupHook.sh
> @@ -0,0 +1,12 @@
> +# shellcheck shell=bash
> +# This script is a hook that sets up a minimal git configuration
> +
> +gitSetup () {
> +    echo "Setting up minimal git configuration..."

Nor this tbh, but we definitely are inconsistent in this area.
