From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tp_smapi: 0.43 -> 0.44-unstable-2025-05-26; remove update script
Date: Thu, 05 Jun 2025 14:16:38 +0000
Message-ID: <414031.rc2128972627@nixpkgs.nixlore.dev>
In-Reply-To: <414031.patch.3e454d9affa7@nixpkgs.nixlore.dev>
References: <414031@nixpkgs.nixlore.dev> <414031.patch.3e454d9affa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414031#discussion_r2128972627
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tp_smapi/default.nix b/pkgs/os-specific/linux/tp_smapi/default.nix
> @@ -2,37 +2,20 @@
> [...]
>    kernel,
> -  writeScript,
> -  coreutils,
> -  gnugrep,
> -  jq,
> -  curl,
> -  common-updater-scripts,
> -  runtimeShell,

Should get removed in the update script commit not the version update
