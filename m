From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mpc: 0.34 -> 0.35
Date: Fri, 01 Nov 2024 01:49:51 +0000
Message-ID: <347387.rc1825342553@nixpkgs.nixlore.dev>
In-Reply-To: <347387.rc1815884060@nixpkgs.nixlore.dev>
References: <347387@nixpkgs.nixlore.dev> <347387.rc1815884060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347387#discussion_r1825342553
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clerk/package.nix b/pkgs/by-name/cl/clerk/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  tmux,
> +  unstableGitUpdater,
> +  util-linux,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "clerk";
> +  version = "0-unstable-2023-10-07";

Done
