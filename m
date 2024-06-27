From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 27 Jun 2024 18:01:02 +0000
Message-ID: <322815.rc1657570894@nixpkgs.nixlore.dev>
In-Reply-To: <322815.rc1656947343@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.rc1656947343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1657570894
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,357 @@
> [...]
> +                  "@system-service"
> +                  "~@privileged"
> +                ];
> +                StateDirectory = "fedimintd-${fedimintdName}";
> +                StateDirectoryMode = "0700";
> +                ExecStart = startScript;
> +
> +                # Hardening measures

Just removed the comment and sorted it all.
