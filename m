From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: split into hooks and into importDubLock
Date: Fri, 27 Sep 2024 23:02:48 +0000
Message-ID: <344744.rc1779285170@nixpkgs.nixlore.dev>
In-Reply-To: <344744.rc1779279537@nixpkgs.nixlore.dev>
References: <344744@nixpkgs.nixlore.dev> <344744.rc1779279537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344744#discussion_r1779285170
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh b/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh
> @@ -0,0 +1,13 @@
> +dubBuildHook() {
> +    runHook preBuild
> +    echo "Executing dubBuildHook"

Could you send an example?, as I don't seem to be able to find what you're referencing here

Running `rg "Executing .*Hook"` only lists example that use `echo`
