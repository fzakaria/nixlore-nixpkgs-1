From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Mon, 08 Jul 2024 09:13:32 +0000
Message-ID: <321948.c2213475867@nixpkgs.nixlore.dev>
In-Reply-To: <321948@nixpkgs.nixlore.dev>
References: <321948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321948#issuecomment-2213475867
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [[🐧❌]](https://hydra.nixos.org/build/265271358) [haskellPackages.cpython](https://hydra.nixos.org/eval/1807525?filter=haskellPackages.cpython) @sheepforce

This suffers from many removed functions in the C-API of python 3.12. I will try to fix this upstream but it will take some time, as the project is more or less dead. For the moment please mark it as broken while I try to get a new release for Python 3.12.
