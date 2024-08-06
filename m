From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Tue, 06 Aug 2024 15:23:42 +0000
Message-ID: <332501.rc1705733266@nixpkgs.nixlore.dev>
In-Reply-To: <332501.rc1704979370@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.rc1704979370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1705733266
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/update.sh b/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
> @@ -0,0 +1,51 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p bash curl coreutils-full jq

I really put it just in case, I don't actually know if all the commands would work without it. I can remove it if you feel like it's redundant.
