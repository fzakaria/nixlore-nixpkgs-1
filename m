From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: improve "enable" descriptions
Date: Wed, 03 Apr 2024 23:10:39 +0000
Message-ID: <301325.rc1550632830@nixpkgs.nixlore.dev>
In-Reply-To: <301325.r1978275830@nixpkgs.nixlore.dev>
References: <301325@nixpkgs.nixlore.dev> <301325.r1978275830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301325#discussion_r1550632830
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -9,7 +9,7 @@ in
>    options.programs.singularity = {
>      enable = mkEnableOption (mdDoc "singularity") // {
>        description = mdDoc ''
> -        Whether to install Singularity/Apptainer with system-level overriding such as SUID support.
> +        Singularity/Apptainer with system-level overriding such as SUID support

Same merging issue here.

Renders as

> Singularity/Apptainer with system-level overriding such as SUID support
