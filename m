From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 15 Jan 2024 21:51:38 +0000
Message-ID: <280592.rc1452763180@nixpkgs.nixlore.dev>
In-Reply-To: <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1452763180
X-GitHub-Login: fricklerhandwerk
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

Maybe better:

```suggestion
    Similar to [](#trivial-builder-writeShellScriptBin) and [](#trivial-builder-writeScriptBin).
```

This will render sensibly in HTML now that https://github.com/NixOS/nixpkgs/pull/277534 is merged.
