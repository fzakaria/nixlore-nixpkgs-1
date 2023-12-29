From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linearmouse: init at 0.9.5
Date: Fri, 29 Dec 2023 15:23:01 +0000
Message-ID: <277481.rc1438301411@nixpkgs.nixlore.dev>
In-Reply-To: <277481.patch.df993bb5b618@nixpkgs.nixlore.dev>
References: <277481@nixpkgs.nixlore.dev> <277481.patch.df993bb5b618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277481#discussion_r1438301411
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/linearmouse/default.nix b/pkgs/os-specific/darwin/linearmouse/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    url = "https://github.com/linearmouse/linearmouse/releases/download/v${finalAttrs.version}/LinearMouse.dmg";
> +    hash = "sha256-T25H2CmDBt3J5zaC8gy87PyJONPsDZpF7S5eksRzgrA=";
> +  };
> +
> +  sourceRoot = "LinearMouse.app";
> +
> +  # https://discourse.nixos.org/t/help-with-error-only-hfs-file-systems-are-supported-on-ventura/25873
> +  unpackCmd = ''

What are you trying to do here?
