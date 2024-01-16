From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at 0.12.4
Date: Tue, 16 Jan 2024 07:11:17 +0000
Message-ID: <280430.rc1453005969@nixpkgs.nixlore.dev>
In-Reply-To: <280430.rc1451782388@nixpkgs.nixlore.dev>
References: <280430@nixpkgs.nixlore.dev> <280430.rc1451782388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280430#discussion_r1453005969
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tftui/default.nix b/pkgs/applications/networking/cluster/tftui/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, textual
> +, enableUsageTracking ? false
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "tftui";
> +  version = "0.12.4";
> +  format = "pyproject";

Thanks for the tip, fixed in 795f3e1cbaae
