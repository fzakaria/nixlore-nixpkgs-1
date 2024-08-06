From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Tue, 06 Aug 2024 06:30:04 +0000
Message-ID: <332501.rc1704979370@nixpkgs.nixlore.dev>
In-Reply-To: <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1704979370
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/update.sh b/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
> @@ -0,0 +1,51 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p bash curl coreutils-full jq

Out of curiosity: which part of update.sh needs coreutils-full?
