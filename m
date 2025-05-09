From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: allow assigning other vsock number ranges
Date: Fri, 09 May 2025 17:57:38 +0000
Message-ID: <405508.rc2082235380@nixpkgs.nixlore.dev>
In-Reply-To: <405508.patch.b8b86834b74b@nixpkgs.nixlore.dev>
References: <405508@nixpkgs.nixlore.dev> <405508.patch.b8b86834b74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405508#discussion_r2082235380
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -89,6 +89,21 @@ in
>  
>      sshBackdoor = {
>        enable = mkEnableOption "vsock-based ssh backdoor for the VM";
> +      vsockOffset = mkOption {

hm we somehow got this duplicated. not sure if necessary?
