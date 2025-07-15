From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pdftext
Date: Tue, 15 Jul 2025 17:27:52 +0000
Message-ID: <380331.c3074551195@nixpkgs.nixlore.dev>
In-Reply-To: <380331@nixpkgs.nixlore.dev>
References: <380331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380331#issuecomment-3074551195
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Btw: Using `postPatch` I was able to write packages for `marker-pdf` and its last missing dependency [`surya-ocr`](https://github.com/VikParuchuri/surya). I would be more than happy to open PRs for these packages, but I am unsure about the usage of `postPatch`.
> 
> Did you publish your package for `marker-pdf` anywhere? I would really appreciate it!! :))

https://github.com/sid115/nix-core/pull/57

Unfortunately, my implementation still results in a runtime error. I proposed a possible fix in the PR above.
