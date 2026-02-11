From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 11 Feb 2026 12:52:36 +0000
Message-ID: <376299.rc2793132702@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.2820f8b92d58@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.2820f8b92d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2793132702
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -8,78 +8,38 @@
> [...]
> -        "sha256-zkinMkPR1hCBbB5BIuqozQZDpjX4eiFXjM6lpwUx1fM=";
> -    outputHashAlgo = "sha256";
> -    outputHashMode = "recursive";
>    };
>  
>    nativeBuildInputs = [
> -    bun
> -    installShellFiles

Here as well, this is required for the postInstall hook.
