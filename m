From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rename to Nixpkgs reference manual and restate purpose
Date: Tue, 05 Dec 2023 17:27:47 +0000
Message-ID: <272183.rc1416039944@nixpkgs.nixlore.dev>
In-Reply-To: <272183.patch.f5dafbfa8303@nixpkgs.nixlore.dev>
References: <272183@nixpkgs.nixlore.dev> <272183.patch.f5dafbfa8303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272183#discussion_r1416039944
X-GitHub-Login: 9999years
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

I'm very dubious on the utility of having guides and reference documentation on totally separate domains, with separate styles and presentation. It undermines the utility of documentation to have it scattered around like this.

Is this reflective of an internal organizational boundary within Nix, [Conway's Law-style](https://en.wikipedia.org/wiki/Conway%27s_law)? I'm not sure why else references and guides would be separated like this.
