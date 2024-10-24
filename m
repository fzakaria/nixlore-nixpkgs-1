From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 16:35:51 +0000
Message-ID: <350751.rc1815363011@nixpkgs.nixlore.dev>
In-Reply-To: <350751.rc1815326856@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.rc1815326856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815363011
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -74,6 +80,7 @@
>                  --force \
>                  --ignore-scripts \
>                  ${installFlags} \

It is removed. Not sure where you're seeing that.
