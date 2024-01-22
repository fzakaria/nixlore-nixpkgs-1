From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 22 Jan 2024 12:09:31 +0000
Message-ID: <279789.rc1461770379@nixpkgs.nixlore.dev>
In-Reply-To: <279789.r1836321455@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.r1836321455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1461770379
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -118,3 +118,74 @@ the latest kernel version that ZFS is compatible with may decrease over time.
> [...]
> +
> +## Using custom EDID files {#sec-linux-config-edid-files}
> +
> +This section describes how to use a custom-tailored EDID file for your monitor.
> +It is helpful in cases when either monitor-side controller or graphic driver .
> +
> +To make custom EDID binaries discoverable you should first create a derivation storing them at
> +`/lib/firmware/edid/` and secondly add that derivation to `hardware.firmware` NixOS option.

```suggestion
`$out/lib/firmware/edid/` and secondly add that derivation to `hardware.firmware` NixOS option.
```
