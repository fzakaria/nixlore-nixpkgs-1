From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Tue, 16 Apr 2024 17:58:49 +0000
Message-ID: <298757.rc1567755351@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.7d7546cf420d@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.7d7546cf420d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1567755351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_openvpn/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_openvpn/default.nix
> @@ -1,7 +1,11 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  python3Packages,
> +}:
>  
>  python3Packages.buildPythonApplication rec {
> -  pname = "check-openvpn";
> +  pname = "check_openvpn";

This should be undone
