From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at 0.12.4
Date: Sun, 14 Jan 2024 18:30:03 +0000
Message-ID: <280430.rc1451782388@nixpkgs.nixlore.dev>
In-Reply-To: <280430.patch.795f3e1cbaae@nixpkgs.nixlore.dev>
References: <280430@nixpkgs.nixlore.dev> <280430.patch.795f3e1cbaae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280430#discussion_r1451782388
X-GitHub-Login: zeuner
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

Should be `pyproject = true;` now (see https://github.com/NixOS/nixpkgs/commit/39c64e232328e09284c766d2b56f2d680e511d41).
