From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-lsp: 0.1.7 -> 0.1.8
Date: Thu, 26 Oct 2023 16:22:28 +0000
Message-ID: <263435.c1781445845@nixpkgs.nixlore.dev>
In-Reply-To: <263435@nixpkgs.nixlore.dev>
References: <263435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263435#issuecomment-1781445845
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest way would be to add the patches to the Coq derivation directly so that everybody using Coq from nixpkgs can benefit from it. If we keep two version of Coq, then things will spiral into complication very quickly.

@ejgallego regarding your question: We would be able to override the math-comp derivations to use the patched Coq if it were a separate derivation but this is a terrible user experience. I think its best just to patch our derivation of Coq for everybody. Obviously after thinking about the changes and making sure they don't affect anything.
