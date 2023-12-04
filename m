From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Mon, 04 Dec 2023 19:37:43 +0000
Message-ID: <272083.rc1414398543@nixpkgs.nixlore.dev>
In-Reply-To: <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1414398543
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,24 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +- Interface naming: Check that the name of the functions/attributes makes sense
> +  - Names should be as self-explanatory as possible
> +  - Names should be as consistent as possible with the rest of `lib`
> +  - If there's no obvious best name, include the alternatives you considered
> +- Documentation: Update the reference documentation to reflect the change
> +  - Add links to related functions
> +- Tests: Add reasonable test coverage for the change
> +- Clean code: Name variables well and add code comments if it's not self-explanatory

thought: I'm sometimes reminded of this when I proofread my own diff.

Should we give a hint?
