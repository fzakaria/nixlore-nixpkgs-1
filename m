From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Sat, 21 Oct 2023 21:58:30 +0000
Message-ID: <262424.rc1367803299@nixpkgs.nixlore.dev>
In-Reply-To: <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev> <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#discussion_r1367803299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,60 +1,122 @@
> [...]
> +, mesa
> +, nss
> +, nspr
> +, expat
> +, systemd
> +, libcap
> +, libdrm
> +, libxkbcommon

might as sort alphabetically too.
