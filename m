From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wandb: 0.19.5 -> 0.19.6
Date: Fri, 07 Feb 2025 23:56:57 +0000
Message-ID: <380225.rc1947335573@nixpkgs.nixlore.dev>
In-Reply-To: <380225.patch.e87f642cb989@nixpkgs.nixlore.dev>
References: <380225@nixpkgs.nixlore.dev> <380225.patch.e87f642cb989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380225#discussion_r1947335573
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -236,12 +236,9 @@ buildPythonPackage rec {
>      tenacity
>      torch
>      tqdm
> +    writableTmpDirAsHomeHook

cool, didn't know about this!
