From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 22 Jan 2024 17:34:39 +0000
Message-ID: <280592.rc1462192874@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452763180@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452763180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1462192874
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -322,22 +333,18 @@ rec {
> [...]
> -    list, e.g. [ "SC2016" ].
> -    Automatically includes sane set of shellopts (errexit, nounset, pipefail)
> -    and handles creation of PATH based on runtimeInputs
> -
> -    Note that the checkPhase uses stdenv.shell for the test run of the script,
> -    while the generated shebang uses runtimeShell. If, for whatever reason,
> -    those were to mismatch you might lose fidelity in the default checks.
> +    Similar to `writeShellScriptBin` and `writeScriptBin`.

OK, updated the manual. I'll leave the argument documentation where it is, so it'll get rendered when nixdoc gets wired up.
