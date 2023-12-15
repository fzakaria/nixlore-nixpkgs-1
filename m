From: "ojeda" <ojeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Fri, 15 Dec 2023 14:02:43 +0000
Message-ID: <272029.rc1428008865@nixpkgs.nixlore.dev>
In-Reply-To: <272029.rc1426676052@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.rc1426676052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1428008865
X-GitHub-Login: ojeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -182,6 +182,8 @@ in {
>        kernelPatches = [
>          kernelPatches.bridge_stp_helper
>          kernelPatches.request_key_helper
> +        kernelPatches.rust-1-72-fix

We want to eventually support a minimum version, but when that will actually happen is unknown -- discussions with upstream Rust are ongoing. There are some details at https://rust-for-linux.com/rust-version-policy and https://rust-for-linux.com/unstable-features (we also have a section about `alloc` there).
