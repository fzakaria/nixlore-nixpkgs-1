From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.check_interfaces: init at 1.4.4
Date: Sat, 19 Oct 2024 11:37:09 +0000
Message-ID: <349568.rc1807297712@nixpkgs.nixlore.dev>
In-Reply-To: <349568.rc1807081284@nixpkgs.nixlore.dev>
References: <349568@nixpkgs.nixlore.dev> <349568.rc1807081284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349568#discussion_r1807297712
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  net-snmp,
> +  nix-update-script,
> +  stdenv,
> +  testers,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "check_interfaces";
> +  version = "1.4.2";

Done.
