From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: split into hooks and into importDubLock
Date: Fri, 11 Oct 2024 19:29:07 +0000
Message-ID: <344744.rc1797350379@nixpkgs.nixlore.dev>
In-Reply-To: <344744.rc1779279537@nixpkgs.nixlore.dev>
References: <344744@nixpkgs.nixlore.dev> <344744.rc1779279537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344744#discussion_r1797350379
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh b/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh
> @@ -0,0 +1,13 @@
> +dubBuildHook() {
> +    runHook preBuild
> +    echo "Executing dubBuildHook"

No, there is nothing that you're missing.

Setting NIX_DEBUG is an ordeal. You have to recompile Nix itself. Here's a hint.

- https://github.com/NixOS/nixpkgs/pull/331794
