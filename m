From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 00:07:06 +0000
Message-ID: <318015.rc1632438226@nixpkgs.nixlore.dev>
In-Reply-To: <318015.patch.296556a320a0@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.patch.296556a320a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1632438226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -147,7 +150,17 @@ let
>          );
>      in
>      lib.setFunctionArgs f (lib.functionArgs f) // { inherit tests; };

```suggestion
    lib.setFunctionArgs f (lib.functionArgs f) // { inherit tests; };

```
