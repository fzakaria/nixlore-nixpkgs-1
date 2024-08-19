From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.MenhirLib: init at 20240715
Date: Mon, 19 Aug 2024 06:25:26 +0000
Message-ID: <334922.c2295759850@nixpkgs.nixlore.dev>
In-Reply-To: <334922@nixpkgs.nixlore.dev>
References: <334922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334922#issuecomment-2295759850
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl
> This breaks compcert 3.8 and does not work with Coq 8.20. This might be easily fixed by adding other versions of `MenhirLib` for different versions of Coq.

I see. I'll add more versions.

> Also, where does the `coq-menhirlib` name comes from? We usually use as attribute name the name of the library (i.e., the one we put in vernacular between `From` and `Require`).

I didn't knew about the convention so I just used the name of the opam package, following the case of `coq-ext-lib`. I also considered `coqPackages.MenhirLib`, but I thought that might be confusing due to existence of `ocamlPackages.menhirLib`. I'll rename the library into `coqPackages.MenhirLib` if you think it is better.
