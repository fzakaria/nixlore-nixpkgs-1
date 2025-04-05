From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: add galera cluster options
Date: Sat, 05 Apr 2025 17:21:04 +0000
Message-ID: <388978.rc2029928070@nixpkgs.nixlore.dev>
In-Reply-To: <388978.rc2028249146@nixpkgs.nixlore.dev>
References: <388978@nixpkgs.nixlore.dev> <388978.rc2028249146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388978#discussion_r2029928070
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -373,6 +373,21 @@
>  
>  - [`system.stateVersion`](#opt-system.stateVersion) is now validated and must be in the `"YY.MM"` format, ideally corresponding to a prior NixOS release.
>  
> +- `services.mysql` now supports easy cluster setup via `services.mysql.galeraCluster` option.

thanks :)
