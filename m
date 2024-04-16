From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Tue, 16 Apr 2024 18:02:19 +0000
Message-ID: <298757.rc1567759128@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.6dd98fa5038c@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.6dd98fa5038c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1567759128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix b/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  generic =
> +    {
> +      pname,
> +      version,
> +      sha256,
> +      description,
> +      buildInputs,
> +      ...

```suggestion
```
This will just hide errors
