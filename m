From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Thu, 14 Dec 2023 12:47:41 +0000
Message-ID: <272029.rc1426676052@nixpkgs.nixlore.dev>
In-Reply-To: <272029.patch.5fca7feab9b1@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.patch.5fca7feab9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1426676052
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -182,6 +182,8 @@ in {
>        kernelPatches = [
>          kernelPatches.bridge_stp_helper
>          kernelPatches.request_key_helper
> +        kernelPatches.rust-1-72-fix

nit: I'm a bit sad we need those patches even if we don't use Rust in the kernel but I guess doing conditionals here is worse in terms of rebuilds.
