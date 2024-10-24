From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 18:36:58 +0000
Message-ID: <350751.rc1815542443@nixpkgs.nixlore.dev>
In-Reply-To: <350751.rc1815326856@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.rc1815326856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815542443
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -74,6 +80,7 @@
>                  --force \
>                  --ignore-scripts \
>                  ${installFlags} \

> It is removed. Not sure where you're seeing that.

I reviewed the PR commit by commit, and this `${installFlags}` usage was removed only in a later commit. It is a nit pick, so I wouldn't have commented about this if this would have been my only comment.
