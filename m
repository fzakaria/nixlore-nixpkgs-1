From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.openbsd_snmp3_check: init at 0.55
Date: Tue, 29 Oct 2024 20:33:23 +0000
Message-ID: <349598.rc1821496240@nixpkgs.nixlore.dev>
In-Reply-To: <349598.patch.12f09fab2e34@nixpkgs.nixlore.dev>
References: <349598@nixpkgs.nixlore.dev> <349598.patch.12f09fab2e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349598#discussion_r1821496240
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix b/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix
> @@ -0,0 +1,42 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  openbsd_snmp3_check,
> +  python3Packages,
> +  stdenv,

```suggestion
```

`stdenv` is now unused
