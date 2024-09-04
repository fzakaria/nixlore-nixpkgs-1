From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Wed, 04 Sep 2024 16:41:37 +0000
Message-ID: <335751.rc1744112973@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742363590@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742363590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1744112973
X-GitHub-Login: philiptaron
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

I like leaving a comment here explaining why things need to get propagated; otherwise, looks good ✅.
