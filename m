From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: fix up dependencies
Date: Fri, 12 Jan 2024 15:15:16 +0000
Message-ID: <280522.rc1450588730@nixpkgs.nixlore.dev>
In-Reply-To: <280522.patch.7995c92514d1@nixpkgs.nixlore.dev>
References: <280522@nixpkgs.nixlore.dev> <280522.patch.7995c92514d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280522#discussion_r1450588730
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -70,7 +70,7 @@ buildPythonPackage rec {
>      crashtest
>      dulwich
>      installer
> -    jsonschema
> +    fastjsonschema

Please keep the alphabetical order.
