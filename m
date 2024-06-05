From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Wed, 05 Jun 2024 14:57:08 +0000
Message-ID: <314395.rc1627948903@nixpkgs.nixlore.dev>
In-Reply-To: <314395.rc1627932489@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.rc1627932489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1627948903
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md b/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md
> @@ -0,0 +1,60 @@
> [...]
> +To update another version, just replace the `"30"` with the appropriate minor revision.
> +
> +If the script should fail, the first goal would be to fix the script. If you are unable to fix the script, open an issue reporting the update script failure with the exact command used and the failure observed.
> +
> +RyanTM bot can automatically do patch upgrades. Update logs are available at versioned urls, e.g. for 1.30.x: https://r.ryantm.com/log/k3s_1_30
> +
> +## Package Removal Process
> +

I was keeping this file the "How" and have documented the "Why" in VERSIONING.md, but I have a thought on resolving this which I can commit in a few hours.
