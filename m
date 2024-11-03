From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sun, 03 Nov 2024 19:03:22 +0000
Message-ID: <348025.c2453542580@nixpkgs.nixlore.dev>
In-Reply-To: <348025@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#issuecomment-2453542580
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[And the prize for the best error message goes to](https://github.com/NixOS/nixpkgs/actions/runs/11653896760/job/32446793138?pr=348025)

> 
> 
> Traceback (most recent call last):
>   File "/nix/store/q64nfqryc6kbpk0r34cvcva6c57whzs8-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/__init__.py", line 49, in main
>     manual.run_cli(args)
>   File "/nix/store/q64nfqryc6kbpk0r34cvcva6c57whzs8-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 704, in run_cli
>     _run_cli_html(args)
>   File "/nix/store/q64nfqryc6kbpk0r34cvcva6c57whzs8-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 696, in _run_cli_html
>     md.convert(args.infile, args.outfile)
>   File "/nix/store/q64nfqryc6kbpk0r34cvcva6c57whzs8-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 523, in convert
>     super().convert(infile, outfile)
>   File "/nix/store/q64nfqryc6kbpk0r34cvcva6c57whzs8-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 41, in convert
>     raise RuntimeError(f"failed to render manual {infile}") from e
> RuntimeError: failed to render manual manual.md
> error:
>         failed to render manual manual.md
> 
> caused by:
>         processing included file build-helpers.md from line 12
> 
> caused by:
>         processing included file hooks/index.md from line 26
> 
> caused by:
>         processing included file hooks/versionCheckHook.section.md from line 38
> 
> caused by:
>
