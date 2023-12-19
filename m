From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Tue, 19 Dec 2023 08:44:12 +0000
Message-ID: <275126.rc1431089112@nixpkgs.nixlore.dev>
In-Reply-To: <275126.patch.ff0ce0571855@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev> <275126.patch.ff0ce0571855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#discussion_r1431089112
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -79,6 +79,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - The `hardware.pulseaudio` module now sets permission of pulse user home directory to 755 when running in "systemWide" mode. It fixes [issue 114399](https://github.com/NixOS/nixpkgs/issues/114399).
>  
> +- `nixos-firewall-tool` now supports nftables and is installed by default when NixOS firewall enables.

```suggestion
- `nixos-firewall-tool` now supports nftables and is installed by default when NixOS firewall is enabled.
```
