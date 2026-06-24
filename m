From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.openbsd_snmp3_check: use versionCheckHook
Date: Wed, 24 Jun 2026 23:04:24 +0000
Message-ID: <361085.rc3470817035@nixpkgs.nixlore.dev>
In-Reply-To: <361085.patch.2d0447130cb6@nixpkgs.nixlore.dev>
References: <361085@nixpkgs.nixlore.dev> <361085.patch.2d0447130cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361085#discussion_r3470817035
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix b/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix

would be nice change to tag

```suggestion
    tag = "v${version}";
```
