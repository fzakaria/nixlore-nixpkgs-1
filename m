From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Tue, 15 Apr 2025 23:34:47 +0000
Message-ID: <398406.rc2045706896@nixpkgs.nixlore.dev>
In-Reply-To: <398406.rc2045297969@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev> <398406.rc2045297969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#discussion_r2045706896
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "blopker";
> +    repo = "codebook";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DDh9yQn5KqsKTi0YP4ulxVMmZv74CgaLA7QF67TnfYY=";
> +  };
> +
> +  buildAndTestSubdir = "crates/codebook-lsp";

based on that the main program should be removed because codebook-lsp isn't the only thing it provides
