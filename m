From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Sat, 09 Nov 2024 13:41:54 +0000
Message-ID: <353513.rc1835373158@nixpkgs.nixlore.dev>
In-Reply-To: <353513.rc1835076598@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.rc1835076598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1835373158
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/README.md b/pkgs/tools/nix/nixos-render-docs/README.md
> @@ -0,0 +1,82 @@
> +# nixos-render-docs
> +
> +A [CommonMark](https://commonmark.org/) and [`man-pages`](https://www.man7.org/linux/man-pages/man7/man-pages.7.html) renderer for the NixOS and Nixpkgs manuals.
> +
> +## Summary
> +
> +NixOS Render Docs is a renderer originally made for documentation written in the [DocBook](https://docbook.org/whatis) format, which was then dropped in support for CommonMark, a flavour of markdown, following [this RFC](https://github.com/NixOS/rfcs/pull/72). This shift aligns the project with more accessible documentation formats and community standards (along with the recent shift to [Diátaxis](https://diataxis.fr/)), enabling easier contributions and enhancing readability for new users.

This is only half-true. The conversion was definitely lossy for the Nix manual, and also broke tons of URLs and workflows. `nixos-render-docs` was tested against the DocBook output and did not loose output fidelity, at least to my knowledge.
