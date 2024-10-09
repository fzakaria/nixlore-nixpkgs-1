From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Wed, 09 Oct 2024 14:18:24 +0000
Message-ID: <298757.rc1793617517@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.ca12846a5903@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.ca12846a5903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1793617517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "check-uptime";
> +  version = "unstable-2016-11-12";

This should have a 0- prefix
