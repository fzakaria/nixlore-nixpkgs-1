From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Sat, 27 Jan 2024 03:20:15 +0000
Message-ID: <280592.rc1468291699@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452759295@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452759295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1468291699
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -367,6 +367,7 @@ rec {
>      , text
>      , runtimeShell ? runtimeShell'
>      , runtimeInputs ? [ ]
> +    , runtimeEnv ? null

Fair enough, we might want to reconsider this in the future though, especially if the need for more makeWrapper-like features comes up.
