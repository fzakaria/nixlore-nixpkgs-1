From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 14 Jan 2026 07:36:56 +0000
Message-ID: <398667.rc2689311292@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2589552809@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2589552809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2689311292
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    nodejs_22
> +    pnpm_10.configHook
> +    git
> +  ];
> +
> +  dontCheckForBrokenSymlinks = true;

Fixed by switching to the latest 3rd version
