From: "ArtixBTW" <ArtixBTW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: properly install Python type-stubs
Date: Mon, 01 Jul 2024 15:44:58 +0000
Message-ID: <317546.c2200496632@nixpkgs.nixlore.dev>
In-Reply-To: <317546@nixpkgs.nixlore.dev>
References: <317546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317546#issuecomment-2200496632
X-GitHub-Login: ArtixBTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 317546` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 32 packages marked as broken and skipped:
> 9 packages failed to build:
> 
>     * ib-controller
> 
>     * python311Packages.pdf2docx
> 
>     * python311Packages.pdf2docx.dist
> 
>     * python311Packages.shimmy
> 
>     * python311Packages.shimmy.dist
> 
>     * python312Packages.opensfm
> 
>     * python312Packages.opensfm.dist
> 
>     * python312Packages.pdf2docx
> 
>     * python312Packages.pdf2docx.dist
> 
> 
> 394 packages built:

`ib-controller`, `pdf2docx`, `opensfm`, & `shimmy` Seem to be failing even on upstream nixpkgs so those don't seem to be related to this this PR
