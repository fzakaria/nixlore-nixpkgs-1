From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 15:14:18 +0000
Message-ID: <424639.rc2205188978@nixpkgs.nixlore.dev>
In-Reply-To: <424639.rc2204695952@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.rc2204695952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2205188978
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

> @gepbird this is all a bit overwhelming, looking forward to your support :)

Yes, for the first time it's harder to get started, feel free to ping me for help any time

> I understand the r-ryantm bot is supposed to do the updates, and was probably waiting for this PR to be merged before suggesting another PR.

For updates that are simple (only need to bump the version and hashes) can be done by r-ryantm. There is a [queue](https://nixpkgs-update-logs.nix-community.org/~supervisor/queue.html) for all the packages it will attempt to update, and if it doesn't make a PR, probably the update failed, you can check the [logs](https://r.ryantm.com/log/n8n/), other r-ryantm info: https://nix-community.org/update-bot/

If you want to make other changes to the package (like adding yourself as a maintainer), you need to make a new PR instead of waiting for r-ryantm
