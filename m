From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable tests
Date: Wed, 07 May 2025 16:29:29 +0000
Message-ID: <404902.rc2078035509@nixpkgs.nixlore.dev>
In-Reply-To: <404902.rc2077835737@nixpkgs.nixlore.dev>
References: <404902@nixpkgs.nixlore.dev> <404902.rc2077835737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404902#discussion_r2078035509
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -791,8 +791,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>    );
>  
> -  doCheck = false; # fails a bunch of tests

Ah yes, my bad! I did set `doCheck = true` to see if the tests get run but didn't re-confirm after removing the line alltogether. Will fix.
