From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Sat, 06 Sep 2025 10:33:53 +0000
Message-ID: <400941.rc2326852375@nixpkgs.nixlore.dev>
In-Reply-To: <400941.rc2316685716@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev> <400941.rc2316685716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#discussion_r2326852375
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,352 @@
> [...]
> +  findutils,
> +  diffutils,
> +  gnupatch,
> +  file,
> +  installShellFiles,
> +  python3,
> +  # Apple dependencies
> +  cctools,

cctools.libtool works, applied the suggestion now
