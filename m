From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] texlive.bin.core: patch ttfdump buffer overflow, CVE 2024-25262
Date: Tue, 26 Mar 2024 10:36:30 +0000
Message-ID: <298761.c2020075312@nixpkgs.nixlore.dev>
In-Reply-To: <298761@nixpkgs.nixlore.dev>
References: <298761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298761#issuecomment-2020075312
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @xworld21 , could you please submit a backport that evals. This automatic one doesn't do it:

```
       error: attribute 'patches' already defined at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/pkgs/tools/typesetting/tex/texlive/bin.nix:126:3
```
