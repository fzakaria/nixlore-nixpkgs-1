From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Wed, 04 Sep 2024 11:03:09 +0000
Message-ID: <335751.rc1743548513@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742363590@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742363590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1743548513
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
> @@ -0,0 +1,55 @@
> [...]
> +let
> +  kernelName = stdenv.hostPlatform.parsed.kernel.name;
> +in
> +makeSetupHook {
> +  name = "tauri-hook";
> +
> +  propagatedBuildInputs = [
> +    cargo

Cargo is needed for the hook to function in hook.sh
