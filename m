From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmake: 2.9.9 -> 3.0.0
Date: Thu, 19 Jun 2025 10:20:46 +0000
Message-ID: <418125.rc2156663256@nixpkgs.nixlore.dev>
In-Reply-To: <418125.rc2156656903@nixpkgs.nixlore.dev>
References: <418125@nixpkgs.nixlore.dev> <418125.rc2156656903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418125#discussion_r2156663256
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmake/package.nix b/pkgs/by-name/xm/xmake/package.nix
> @@ -1,28 +1,38 @@
> [...]
> +  version = "3.0.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/xmake-io/xmake.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-JY94DaSZ12pRrcCPxoPaECRA8rMK6/fNNyr/F8Htu8A=";
> +    fetchSubmodules = true;
>    };

Have you tried `fetchSubmodules = true`?

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub

> If leaveDotGit, deepClone or fetchSubmodules are set to true, fetchFromGitHub will use fetchgit instead.
