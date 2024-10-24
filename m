From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 16:17:08 +0000
Message-ID: <350751.rc1815331459@nixpkgs.nixlore.dev>
In-Reply-To: <350751.patch.698f4accb3a8@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.patch.698f4accb3a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815331459
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -79,8 +80,8 @@
>              pnpm install \
>                  --force \
>                  --ignore-scripts \
> -                ${installFlags} \

Hmm OK I guess it'd simply have been more correct to remove that in the previous commit.
