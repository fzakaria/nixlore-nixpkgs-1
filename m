From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 5.3.4 -> 5.4.1
Date: Fri, 26 Jul 2024 09:00:02 +0000
Message-ID: <329842.c2252288158@nixpkgs.nixlore.dev>
In-Reply-To: <329842@nixpkgs.nixlore.dev>
References: <329842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329842#issuecomment-2252288158
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 10 packages failed to build:
> 
>     * k2pdfopt
> 
>     * libsForQt5.pix (plasma5Packages.pix)
> 
>     * python311Packages.layoutparser
> 
>     * python311Packages.layoutparser.dist
> 
>     * python311Packages.pdf2docx
> 
>     * python311Packages.pdf2docx.dist
> 
>     * python312Packages.layoutparser
> 
>     * python312Packages.layoutparser.dist
> 
>     * python312Packages.pdf2docx
> 
>     * python312Packages.pdf2docx.dist

* `libsForQt5.pix`: fails on the parent commit
* `python311Packages.pdf2docx`: fails on the parent commit
* `python312Packages.pdf2docx`: fails on the parent commit

The remaining failures are indirect
