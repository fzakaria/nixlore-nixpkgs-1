From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Wed, 26 Jun 2024 13:50:13 +0000
Message-ID: <322512.rc1654894874@nixpkgs.nixlore.dev>
In-Reply-To: <322512.rc1654854426@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev> <322512.rc1654854426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1654894874
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -0,0 +1,29 @@
> +# A shell to get tooling for Nixpkgs development
> +#
> +# Note: We intentionally don't use Flakes here,
> +# because it would require copying all of Nixpkgs every time the shell is refreshed.

Maybe the comment is referring to how flake repos are copied to the nix store before being evaluated?
