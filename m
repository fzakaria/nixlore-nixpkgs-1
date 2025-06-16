From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Nixos render docs split pages
Date: Mon, 16 Jun 2025 12:54:50 +0000
Message-ID: <409083.rc2149943972@nixpkgs.nixlore.dev>
In-Reply-To: <409083.patch.3e166129fc7a@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev> <409083.patch.3e166129fc7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083#discussion_r2149943972
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -681,7 +740,8 @@ def _postprocess(self, infile: Path, outfile: Path, tokens: Sequence[Token]) ->
>                      drop_target=True
>                  )
>  
> -        TocEntry.collect_and_link(self._xref_targets, tokens)
> +        res = TocEntry.collect_and_link(self._xref_targets, tokens)

That `res` seems to be unused
