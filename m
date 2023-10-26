From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-lsp: 0.1.7 -> 0.1.8
Date: Thu, 26 Oct 2023 08:08:39 +0000
Message-ID: <263435.c1780620077@nixpkgs.nixlore.dev>
In-Reply-To: <263435@nixpkgs.nixlore.dev>
References: <263435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263435#issuecomment-1780620077
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do these bug fixes correspond to simple patches? Because one easy way to do that would be to add them as patches to the Coq derivation directly (if other maintainers, such as @vbgl agrees).

Alternatively, if only coq-lsp needs these patches, but coq-lsp built with a patched Coq would still be able to load libraries built with an unpatched Coq, we could specifically override the Coq dependency in the coq-lsp derivation (which means that people using coq-lsp would build / download two versions of Coq instead of just one...).
