From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sat, 03 Jan 2026 03:16:58 +0000
Message-ID: <399463.rc2658680018@nixpkgs.nixlore.dev>
In-Reply-To: <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2658680018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +  ethtool,
> +  # section_multipathing
> +  multipathSupport ? false,
> +  multipath-tools,
> +  # section_checkmk
> +  gnused,
> +  python3,
> +  # encryption handlers

```suggestion
  lnxSupport ? true,
  ethtool,
  multipathSupport ? false,
  multipath-tools,
  gnused,
  python3,
```
