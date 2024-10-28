From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.manubulon-snmp-plugins: init at 2.1.0-unstable-2024-03-13
Date: Mon, 28 Oct 2024 21:36:19 +0000
Message-ID: <349583.rc1819797481@nixpkgs.nixlore.dev>
In-Reply-To: <349583.rc1819681371@nixpkgs.nixlore.dev>
References: <349583@nixpkgs.nixlore.dev> <349583.rc1819681371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349583#discussion_r1819797481
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix b/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix
> @@ -0,0 +1,197 @@
> [...]
> +  pname = "manubulon-snmp-plugins";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "SteScho";
> +    repo = "manubulon-snmp";
> +    rev = "v${version}";
> +    sha256 = "sha256-I4wKAy704ddoseb7NFBj7+O7l1Sy2JItoe6wrBUaJRQ=";

Done.
