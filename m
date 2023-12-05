From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rename to Nixpkgs reference manual and restate purpose
Date: Tue, 05 Dec 2023 19:30:02 +0000
Message-ID: <272183.rc1416183728@nixpkgs.nixlore.dev>
In-Reply-To: <272183.rc1416039944@nixpkgs.nixlore.dev>
References: <272183@nixpkgs.nixlore.dev> <272183.rc1416039944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272183#discussion_r1416183728
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,13 +1,15 @@
> [...]
> 
> -This directory houses the sources files for the Nixpkgs manual.
> +This directory houses the sources files for the Nixpkgs reference manual.
> 
> -You can find the [rendered documentation for Nixpkgs `unstable` on nixos.org](https://nixos.org/manual/nixpkgs/unstable/).
> -The rendering tool is [nixos-render-docs](../pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs), sometimes abbreviated `nrd`.
> +Going forward, it should only contain [reference](https://nix.dev/contributing/documentation/diataxis#reference) documentation.
> +For tutorials and guides, contribute to <https://nix.dev/> instead.

> > don't necessarily belong in a single repo, topic-wise.

Most tutorials start from a low level of understanding, and provides info about Nix, as well as Nixpkgs and possibly other projects.
This might not apply to all tutorials, but managing this across many repos adds a lot of complexity for the docs team.

> > different kind of process than reference documentation.

Writing a good tutorial is much harder than writing reference docs. It requires more attention to the audience, their skill level, how it fits into the bigger picture of the set of tutorials.

See [The problem with tutorials](https://diataxis.fr/tutorials/#the-problem-of-tutorials) at diataxis.
