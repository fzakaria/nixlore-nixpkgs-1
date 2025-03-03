From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 03 Mar 2025 19:09:43 +0000
Message-ID: <384857.rc1978041658@nixpkgs.nixlore.dev>
In-Reply-To: <384857.rc1977959034@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.rc1977959034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1978041658
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  buildEnv,
> +  makeWrapper,
> +  writers,
> +  treefmt2,
> +  nixfmt-rfc-style,
> +  nixfmt-tree,
> +
> +  settings ? {



treefmt-nix is great, but for simple cases maybe it's overkill.

I wonder if having modular settings here offers a nice middle ground of flexibility and simplicity, without needing another dependency.

Just food for thought, not necessarily feedback on this PR
