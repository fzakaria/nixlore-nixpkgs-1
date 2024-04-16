From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Tue, 16 Apr 2024 18:04:16 +0000
Message-ID: <298757.rc1567761138@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.a521fec1bf29@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.a521fec1bf29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1567761138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -159,6 +159,17 @@ mapAliases ({
> [...]
> +  check-esxi-hardware = lib.warn "'check-esxi-hardware' has been renamed to 'nagiosPlugins.check_esxi_hardware'" nagiosPlugins.check_esxi_hardware; # Added 2024-03-24
> +  check-mssql-health = lib.warn "'check-mssql-health' has been renamed to 'nagiosPlugins.check_mssql_health'" nagiosPlugins.check_mssql_health; # Added 2024-03-24
> +  check-nwc-health = lib.warn "'check-nwc-health' has been renamed to 'nagiosPlugins.check_nwc_health'" nagiosPlugins.check_nwc_health; # Added 2024-03-24
> +  check-openvpn = lib.warn "'check-openvpn' has been renamed to 'nagiosPlugins.check_openvpn'" nagiosPlugins.check_openvpn; # Added 2024-03-24
> +  check-ups-health = lib.warn "'check-ups-health' has been renamed to 'nagiosPlugins.check_ups_health'" nagiosPlugins.check_ups_health; # Added 2024-03-24
> +  check-uptime = lib.warn "'check-uptime' has been renamed to 'nagiosPlugins.check_uptime'" nagiosPlugins.check_uptime; # Added 2024-03-24
> +  check-wmiplus = lib.warn "'check-wmiplus' has been renamed to 'nagiosPlugins.check_wmi_plus'" nagiosPlugins.check_wmi_plus; # Added 2024-03-24
> +  checkSSLCert = lib.warn "'checkSSLCert' has been renamed to 'nagiosPlugins.check_ssl_cert'" nagiosPlugins.check_ssl_cert; # Added 2024-03-24

We don't do warnings here. Ofborg forbids the usage of aliases and lib.warn anyway and people interested in not using aliases can turn them off via config.allowAliases.
