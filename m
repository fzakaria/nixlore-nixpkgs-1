From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 15 Jan 2024 22:47:13 +0000
Message-ID: <280592.rc1452784315@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452760334@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452760334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1452784315
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -363,16 +359,61 @@ rec {
> [...]
> -    , excludeShellChecks ? [ ]
> -    , bashOptions ? [ "errexit" "nounset" "pipefail" ]
> -    , ...
> +    {
> +      /* The name of the script to write.
> +
> +         Type: String
> +       */

Yeah that could be done with `nixdoc`, just like with the `lib` docs.
