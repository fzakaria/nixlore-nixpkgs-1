From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Sat, 27 Jan 2024 03:27:22 +0000
Message-ID: <280592.rc1468294808@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452763180@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452763180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1468294808
X-GitHub-Login: infinisil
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

I guess it's good to have docs at all, so I don't want to block on this, but really it would be best if the docs were actually visible from the manual instead of people having to look through the source all the time.

Also I want to highlight that @DanielSidhion is recently writing some really nice rendered documentation for function arguments: https://github.com/NixOS/nixpkgs/blob/7d021ca26b35606f3b0382b8811c51c0b65aef30/doc/build-helpers/images/dockertools.section.md#L28

Rendered: https://nixos.org/manual/nixpkgs/unstable/#ssec-pkgs-dockerTools-buildImage-inputs
