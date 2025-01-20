From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-greemdev: rename to ryubing, 1.2.78 -> 1.2.80
Date: Mon, 20 Jan 2025 22:22:30 +0000
Message-ID: <375297.rc1922883308@nixpkgs.nixlore.dev>
In-Reply-To: <375297.patch.255128254232@nixpkgs.nixlore.dev>
References: <375297@nixpkgs.nixlore.dev> <375297.patch.255128254232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375297#discussion_r1922883308
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
> @@ -128,9 +127,9 @@ buildDotnetModule rec {
> [...]
>  
>    meta = with lib; {
> -    homepage = "https://github.com/GreemDev/Ryujinx";
> -    changelog = "https://github.com/GreemDev/Ryujinx/wiki/Changelog";
> -    description = "Experimental Nintendo Switch Emulator written in C# (QoL fork)";
> +    homepage = "https://github.com/Ryubing/Ryujinx";
> +    changelog = "https://github.com/Ryubing/Ryujinx/wiki/Changelog";
> +    description = "Experimental Nintendo Switch Emulator written in C# (Ryubing fork)";

```suggestion
    description = "Experimental Nintendo Switch Emulator written in C# (forked from ryujinx)";
```
