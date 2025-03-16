From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsky-cli: init at 0.0.73
Date: Sun, 16 Mar 2025 17:08:21 +0000
Message-ID: <390182.rc1997663643@nixpkgs.nixlore.dev>
In-Reply-To: <390182.rc1997328611@nixpkgs.nixlore.dev>
References: <390182@nixpkgs.nixlore.dev> <390182.rc1997328611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390182#discussion_r1997663643
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsky-cli/package.nix b/pkgs/by-name/bs/bsky-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchFromGitHub,
> +  libpcap,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +let
> +  version = "0.0.73";
> +in

Job done, the PR has been merged, feel free to use `finalAttrs` in the future.
