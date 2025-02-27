From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testBuildFailure': init
Date: Thu, 27 Feb 2025 17:57:56 +0000
Message-ID: <383511.rc1974087875@nixpkgs.nixlore.dev>
In-Reply-To: <383511.rc1972131497@nixpkgs.nixlore.dev>
References: <383511@nixpkgs.nixlore.dev> <383511.rc1972131497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383511#discussion_r1974087875
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testBuildFailurePrime/default.nix b/pkgs/build-support/testers/testBuildFailurePrime/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      expectedBuilderExitCode ? 1,
> +      expectedBuilderLogEntries ? [ ],
> +      script ? "",
> +    }:
> +    let
> +      failed = testBuildFailure drv;
> +    in
> +    stdenvNoCC.mkDerivation {

See https://github.com/NixOS/nixpkgs/pull/383511#discussion_r1974087644
