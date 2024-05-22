From: "javaes" <javaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pypdf: 4.1.0 -> 4.2.0
Date: Wed, 22 May 2024 19:09:44 +0000
Message-ID: <313482.c2125561760@nixpkgs.nixlore.dev>
In-Reply-To: <313482@nixpkgs.nixlore.dev>
References: <313482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313482#issuecomment-2125561760
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 313482` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 6 packages failed to build:
>
>     * comic-mandown
>
>     * comic-mandown.dist
>
>     * pretix
>
>     * pretix.dist
>
>     * python312Packages.xhtml2pdf
>
>     * python312Packages.xhtml2pdf.dist
>
>
> 60 packages built:

My run of nixkpgs-review had a slightly different result, `pretix` built successfully:

Result of `nixpkgs-review pr 313482` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- comic-mandown
- comic-mandown.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist

  62 packages built:

- calibre-web
- calibre-web.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- maigret
- maigret.dist
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- pretix
- pretix.dist
- private-gpt
- private-gpt.dist
- python311Packages.camelot
- python311Packages.camelot.dist
- python311Packages.clarifai
- python311Packages.clarifai.dist
- python311Packages.comicon
- python311Packages.comicon.dist
- python311Packages.fpdf2
- python311Packages.fpdf2.dist
- python311Packages.llama-index
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index.dist
- python311Packages.mandown
- python311Packages.mandown.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.pypdf
- python311Packages.pypdf.dist
- python311Packages.pypdf.doc
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.camelot
- python312Packages.camelot.dist
- python312Packages.clarifai
- python312Packages.clarifai.dist
- python312Packages.comicon
- python312Packages.comicon.dist
- python312Packages.fpdf2
- python312Packages.fpdf2.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pypdf
- python312Packages.pypdf.dist
- python312Packages.pypdf.doc
- sasview
- sasview.dist

`xhtml2pdf` was already broken on `master`: https://hydra.nixos.org/build/260201967
`comic-mandown` as well: https://hydra.nixos.org/build/260729304
