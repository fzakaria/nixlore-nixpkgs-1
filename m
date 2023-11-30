From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Thu, 30 Nov 2023 18:55:02 +0000
Message-ID: <261704.rc1411136996@nixpkgs.nixlore.dev>
In-Reply-To: <261704.rc1407506950@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.rc1407506950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1411136996
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dublin-traceroute.nix b/nixos/modules/programs/dublin-traceroute.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  options = {
> +    programs.dublin-traceroute = {
> +      enable = mkEnableOption (mdDoc ''
> +      dublin-traceroute, add it to the global environment and configure a setcap wrapper for it.
> +      '');
> +
> +      package = mkPackageOptionMD pkgs "dublin-traceroute" { };

Sorry about that, I did not intend to block the PR.
