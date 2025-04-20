From: "tomjnixon" <tomjnixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencamlib: init at 2023.01.11, and use in freecad
Date: Sun, 20 Apr 2025 00:31:10 +0000
Message-ID: <400063.c2816922355@nixpkgs.nixlore.dev>
In-Reply-To: <400063@nixpkgs.nixlore.dev>
References: <400063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400063#issuecomment-2816922355
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, i've made the requested changes. Also fixed the init commit message to better match other python packages.

I picked `lgpl21` rather than `lgpl21Plus` because the readme says:

> From August 2018 OpenCAMLib is released under LGPL license.

And includes an LGPL 2.1 sticker.

The LGPL 2.1 text in `COPYING` says:

> Each version is given a distinguishing version number.  If the Library
> specifies a version number of this License which applies to it and
> "any later version", you have the option of following the terms and
> conditions either of that version or of any later version published by
> the Free Software Foundation.  If the Library does not specify a
> license version number, you may choose any version ever published by
> the Free Software Foundation.

Arguably a version number is specified (in `COPYING` and the sticker), so as published it's just 2.1.

Curiously the anaconda package specifies LGPL 2.1 or later, since this commit (by a recent opencamlib contributor):

https://github.com/conda-forge/opencamlib-feedstock/commit/3113199501adf582cb5fc07a17ec1d38c49be1b6

I think it's best to leave it as-is unless it is clarified in the opencamlib repository.
