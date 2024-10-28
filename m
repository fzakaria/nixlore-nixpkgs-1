From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.manubulon-snmp-plugins: init at 2.1.0-unstable-2024-03-13
Date: Mon, 28 Oct 2024 21:36:26 +0000
Message-ID: <349583.rc1819797562@nixpkgs.nixlore.dev>
In-Reply-To: <349583.rc1819683353@nixpkgs.nixlore.dev>
References: <349583@nixpkgs.nixlore.dev> <349583.rc1819683353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349583#discussion_r1819797562
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix b/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix
> @@ -0,0 +1,197 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = manubulon-snmp-plugins;
> +      # Program returns status code 3
> +      command = "check_snmp_int.pl --version || true";
> +      version = "check_snmp_int version : ${version}";

Done, thanks!
