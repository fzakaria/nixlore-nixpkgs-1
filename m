From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] await: init at 0.999
Date: Thu, 25 Jan 2024 13:58:59 +0000
Message-ID: <283504.rc1466418687@nixpkgs.nixlore.dev>
In-Reply-To: <283504.patch.e94d6f865ddc@nixpkgs.nixlore.dev>
References: <283504@nixpkgs.nixlore.dev> <283504.patch.e94d6f865ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283504#discussion_r1466418687
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/await/package.nix b/pkgs/by-name/aw/await/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "slavaGanzin";
> +    repo = "await";
> +    rev = "v${version}";
> +    hash = "sha256-z178TKA0x6UnpBQaA8dig2FLeJKGxPndfvwtmylAD90=";
> +  };
> +
> +  buildPhase = ''

please also run the preBuild and postBuild hook.
