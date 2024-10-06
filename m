From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: split into hooks and into importDubLock
Date: Sun, 06 Oct 2024 10:15:33 +0000
Message-ID: <344744.rc1789012385@nixpkgs.nixlore.dev>
In-Reply-To: <344744.rc1779279537@nixpkgs.nixlore.dev>
References: <344744@nixpkgs.nixlore.dev> <344744.rc1779279537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344744#discussion_r1789012385
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh b/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh
> @@ -0,0 +1,13 @@
> +dubBuildHook() {
> +    runHook preBuild
> +    echo "Executing dubBuildHook"

Sorry for the slow response.

I'm not able to see any of the output from `nix*Log` functions.
I tried `NIX_DEBUG=7 nix-build -A some-package --verbose --impure`
It seems that `NIX_DEBUG` is not set at all for me during the build.

Is there something I'm missing?
