From: "ejgallego" <ejgallego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-lsp: 0.1.7 -> 0.1.8
Date: Wed, 25 Oct 2023 21:49:57 +0000
Message-ID: <263435.c1780105321@nixpkgs.nixlore.dev>
In-Reply-To: <263435@nixpkgs.nixlore.dev>
References: <263435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263435#issuecomment-1780105321
X-GitHub-Login: ejgallego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @Zimmi48 @Alizter !

Question: several Coq versions have bugs that while fixed in our `lsp` branches, didn't arrive to Coq upstream. In particular:
- problems working with multiple files: fixed in Coq 8.17.1, lower versions need branch with fix
- problems due to async interruptions: fixed in `master`, hopefully in 8.18.1 too

There bugs are serious and actually affect all document managers; is it possible to tell Nix to build `coq-lsp` using one of the branches that have been fixed?
