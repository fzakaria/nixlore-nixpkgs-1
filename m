From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schilytools: init at 2024-03-21
Date: Fri, 08 Aug 2025 07:15:11 +0000
Message-ID: <304628.rc2262134621@nixpkgs.nixlore.dev>
In-Reply-To: <304628.patch.e54b016d636b@nixpkgs.nixlore.dev>
References: <304628@nixpkgs.nixlore.dev> <304628.patch.e54b016d636b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304628#discussion_r2262134621
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schilytools/package.nix b/pkgs/by-name/sc/schilytools/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchurl,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "schilytools";
> +  version = "2024-03-21";
> +
> +  src = fetchurl {

Why not use `fetchFromGitea`?
