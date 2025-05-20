From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 16:24:24 +0000
Message-ID: <405607.rc2098395108@nixpkgs.nixlore.dev>
In-Reply-To: <405607.rc2098312221@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.rc2098312221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098395108
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
> @@ -381,6 +383,7 @@ in
>            APP_CACHE_DIR = "${cfg.dataDir}/var/cache";
>            APP_LOG_DIR = "${cfg.dataDir}/var/log";
>          };
> +        phpPackage = lib.mkDefault pkgs.php83;

> I've pushed changes for this.

Thanks for your responsiveness.

> Let me know if this resolves it to your satisfaction!

I'm only providing you my opinion as what I would do differently.
I'm no longer a committer. And I can no longer merge code.
After your PR is approved by reviewers. I suggest you to add an active committer for merging it.
