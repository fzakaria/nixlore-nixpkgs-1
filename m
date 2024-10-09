From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Wed, 09 Oct 2024 14:19:00 +0000
Message-ID: <298757.rc1793618540@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.6dd98fa5038c@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.6dd98fa5038c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1793618540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix b/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      description,
> +      buildInputs,
> +    }:
> +    stdenv.mkDerivation {
> +      inherit pname version;
> +
> +      src = fetchurl {
> +        url = "https://labs.consol.de/assets/downloads/nagios/${pname}-${version}.tar.gz";

pname should not be substituted in urls
