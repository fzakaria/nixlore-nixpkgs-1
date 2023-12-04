From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Mon, 04 Dec 2023 20:54:55 +0000
Message-ID: <272083.rc1414484441@nixpkgs.nixlore.dev>
In-Reply-To: <272083.rc1414370808@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.rc1414370808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1414484441
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,24 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
>  - [`options.nix`](options.nix): `lib.options` for anything relating to option definitions
>  - [`types.nix`](types.nix): `lib.types` for module system types
>  
> +## Contributing
> +
> +Follow these guidelines for proposing a change to the interface of `lib`:
> +- Motivation: Clearly describe why the change is necessary and its use cases

If your suggestion is to use imperative titles, I believe this is better:
```text
- Do that thing
   
  <More details about why doing that things is good>
```
