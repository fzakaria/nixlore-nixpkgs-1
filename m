From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rename to Nixpkgs reference manual and restate purpose
Date: Tue, 05 Dec 2023 19:36:31 +0000
Message-ID: <272183.rc1416189769@nixpkgs.nixlore.dev>
In-Reply-To: <272183.rc1416039944@nixpkgs.nixlore.dev>
References: <272183@nixpkgs.nixlore.dev> <272183.rc1416039944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272183#discussion_r1416189769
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

>  This might not apply to all tutorials, but managing this across many repos adds a lot of complexity for the docs team.

I agree — is the documentation team going to move the Nix manual, Nixpkgs manual, and NixOS manual into the nix.dev repo?

> Writing a good tutorial is much harder than writing reference docs.

I agree, but how is this related to what repository or domain the tutorials are maintained on?
