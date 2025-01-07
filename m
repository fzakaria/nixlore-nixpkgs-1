From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Tue, 07 Jan 2025 14:17:11 +0000
Message-ID: <334482.rc1905521389@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795811366@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795811366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1905521389
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +        :::
> +      '';
> +    };
> +
> +    dataDir = mkOption {
> +      type = types.path;
> +      example = "/home/nixos/git";
> +

In my opinion, we should allow specifying the nixpkgs directory, I don't want the nixpkgs .git repo to bloat up my system twice.

Also the unnecessary initial git clone.
