From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 19:35:37 +0000
Message-ID: <350751.rc1815603772@nixpkgs.nixlore.dev>
In-Reply-To: <350751.rc1815329850@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.rc1815329850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815603772
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
> @@ -23,10 +23,13 @@ pnpmConfigHook() {
>      pnpm config set store-dir "$STORE_PATH"
>  
>      echo "Installing dependencies"
> -
> -    if [[ -n "$pnpmWorkspace" ]]; then

Fair enough, I'll add the check.
