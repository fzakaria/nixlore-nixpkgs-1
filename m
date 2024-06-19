From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Wed, 19 Jun 2024 21:23:27 +0000
Message-ID: <313497.rc1646697423@nixpkgs.nixlore.dev>
In-Reply-To: <313497.rc1635069983@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.rc1635069983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1646697423
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.sh b/pkgs/tools/nix/nixos-option/nixos-option.sh
> @@ -0,0 +1,51 @@
> +#! @runtimeShell@

Good point, i haven't really used it since I haven't written many "real" (not just for my own use) shellscripts. I didn't see any specific hooks for it but I guess I can just add `# shellcheck shell=bash` and explicitly invoke `shellcheck` on the script in the checkPhase
