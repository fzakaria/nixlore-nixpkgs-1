From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Wed, 23 Oct 2024 18:33:16 +0000
Message-ID: <350751.rc1813334415@nixpkgs.nixlore.dev>
In-Reply-To: <350751.patch.698f4accb3a8@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.patch.698f4accb3a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1813334415
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -16,7 +16,9 @@
>        hash ? "",
>        pname,
>        pnpmWorkspace ? "",
> +      pnpmWorkspaces ? [ ],
>        prePnpmInstall ? "",
> +      pnpmInstallFlags ? [ ],

Can you mention this with an example in the docs?
