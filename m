From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sun, 04 Jan 2026 16:22:12 +0000
Message-ID: <399463.rc2659773964@nixpkgs.nixlore.dev>
In-Reply-To: <399463.rc2658679799@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.rc2658679799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2659773964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +  varnish,
> +  ntpdSupport ? false,
> +  ntp,
> +}:
> +let
> +  major = "2.4.0p12";
> +  patch = "-1";
> +  version = major + patch;

Its not used in the download url. We only use major there which is basically version and makes this a lot confusing.
