From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: allow assigning other vsock number ranges
Date: Sat, 10 May 2025 08:40:52 +0000
Message-ID: <405508.rc2083046228@nixpkgs.nixlore.dev>
In-Reply-To: <405508.rc2082235380@nixpkgs.nixlore.dev>
References: <405508@nixpkgs.nixlore.dev> <405508.rc2082235380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405508#discussion_r2083046228
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -89,6 +89,21 @@ in
>  
>      sshBackdoor = {
>        enable = mkEnableOption "vsock-based ssh backdoor for the VM";
> +      vsockOffset = mkOption {

Done!
