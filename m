From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 22 Jan 2024 17:25:16 +0000
Message-ID: <280592.rc1462181556@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452759295@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452759295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1462181556
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -367,6 +367,7 @@ rec {
>      , text
>      , runtimeShell ? runtimeShell'
>      , runtimeInputs ? [ ]
> +    , runtimeEnv ? null

`makeWrapper` doesn't support setting values to lists or maps. I also think it's nicer to keep the written script contained to one file.
