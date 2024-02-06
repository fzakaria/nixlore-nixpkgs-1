From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Tue, 06 Feb 2024 17:00:43 +0000
Message-ID: <279789.rc1480253385@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1480253385
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -136,3 +136,85 @@ the latest kernel version that ZFS is compatible with may decrease over time.
>  An example: the latest version ZFS is compatible with is 5.19 which is a non-longterm version. When 5.19
>  is out of maintenance, the latest supported kernel version is 5.15 because it's longterm and the versions
>  5.16, 5.17 and 5.18 are already out of maintenance because they're non-longterm.
> +
> +## Using custom EDID files {#sec-linux-config-edid-files}
> +
> +This section describes how to use a custom-tailored EDID file for your monitor.
> +It is helpful in cases when either monitor-side controller or graphic driver .

when either what?
The sentence is incomplete.
