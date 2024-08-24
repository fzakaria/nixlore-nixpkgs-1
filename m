From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.openllm: 0.5.7 -> 0.6.10; python312Packages.bentoml: 1.2.18 -> 1.3.3
Date: Sat, 24 Aug 2024 07:14:06 +0000
Message-ID: <336924.rc1729787451@nixpkgs.nixlore.dev>
In-Reply-To: <336924.patch.77707d800f2f@nixpkgs.nixlore.dev>
References: <336924@nixpkgs.nixlore.dev> <336924.patch.77707d800f2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336924#discussion_r1729787451
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openllm/package.nix b/pkgs/by-name/op/openllm/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  # no tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "openllm" ];
> +
> +  meta = with lib; {

Shouldn't we add `meta.mainProgram` set to `openllm` ?
