From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Sat, 26 Apr 2025 17:23:52 +0000
Message-ID: <398141.rc2061498214@nixpkgs.nixlore.dev>
In-Reply-To: <398141.patch.39529f928b82@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.patch.39529f928b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2061498214
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -21,82 +24,93 @@
> [...]
> +              };
> +
> +          editline = editline.override {
> +            inherit ncurses;
> +            enableTermcap = true;
> +          };
> +
> +          systemtap = linuxPackages.systemtap.override { withStap = false; };

this should be obsolete, and this can use the systemtap-sdt alias instead now
