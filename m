From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 14:21:02 +0000
Message-ID: <287236.rc1487945843@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.5e9af4a3d09a@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.5e9af4a3d09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487945843
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
> @@ -2,55 +2,113 @@
> [...]
> +
> +## Additional configuration {#module-services-netbird-configuration}
> +
> +Each Netbird client service:
> +
> +- by default runs in `hardened = true` configuration,
> +- by default starts with the system `autoStart = true`,
> +- can be additionally configured with `environment`,

```suggestion
- runs by default in a hardened mode,
- starts by default alongside the sytem,
- can be additionally configured with environment variables,
```
