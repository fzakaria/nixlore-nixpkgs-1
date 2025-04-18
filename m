From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyq: 9.1.0 -> 10.0.0; refactor
Date: Fri, 18 Apr 2025 17:13:10 +0000
Message-ID: <398926.rc2050886048@nixpkgs.nixlore.dev>
In-Reply-To: <398926.patch.e3a5955f3b26@nixpkgs.nixlore.dev>
References: <398926@nixpkgs.nixlore.dev> <398926.patch.e3a5955f3b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398926#discussion_r2050886048
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
> @@ -18,14 +18,14 @@
> [...]
>    pname = "CopyQ";
>    version = "10.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "hluk";
>      repo = "CopyQ";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

This is wrong https://github.com/NixOS/nixpkgs/issues/310373
