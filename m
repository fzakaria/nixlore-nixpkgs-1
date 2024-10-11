From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: split into hooks and into importDubLock
Date: Fri, 11 Oct 2024 22:20:11 +0000
Message-ID: <344744.rc1797465669@nixpkgs.nixlore.dev>
In-Reply-To: <344744.rc1779279537@nixpkgs.nixlore.dev>
References: <344744@nixpkgs.nixlore.dev> <344744.rc1779279537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344744#discussion_r1797465669
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh b/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh
> @@ -0,0 +1,13 @@
> +dubBuildHook() {
> +    runHook preBuild
> +    echo "Executing dubBuildHook"

Hmm, I see, thanks for the info.
Seeing this, I don't think I really want to use the nix*Log functions here, so I'll stay with the status-quo.
If it gets replaced anyway in a treewide, I wont complain.
