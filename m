From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 08:04:07 +0000
Message-ID: <353513.rc1827320132@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1827320132
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.js b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.js
> @@ -0,0 +1,14 @@
> [...]
> +// it is written to minimize the latency between page load and redirect.
> +// therefore we avoid function calls, copying data, and unnecessary loops.
> +
> +// anchor starts with the hash character (`#`),
> +// but our redirect declarations don't, so we strip it.
> +// example:
> +//     document.location.hash -> '#foo'
> +//     document.location.hash.substring(1) -> 'foo'

```suggestion
```

Not needed for this small amount of code, the comment was only relevant in the original context.
