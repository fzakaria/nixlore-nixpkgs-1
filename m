From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-lsp: add `ocamlformat-rpc` to `$PATH`
Date: Sat, 10 May 2025 08:20:13 +0000
Message-ID: <404965.c2868626804@nixpkgs.nixlore.dev>
In-Reply-To: <404965@nixpkgs.nixlore.dev>
References: <404965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404965#issuecomment-2868626804
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a little bit since I did OCaml development, but last I checked the version of ocamlformat could change between projects and frequently did. Should we really bundle it with the OCaml lsp?

I agree that splitting the outputs upstream would be a good idea but I don't think it solves the above problem anyway?
