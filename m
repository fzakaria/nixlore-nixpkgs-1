From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.pyexcel-{ods,xls}: remove nose dependency; modernize
Date: Mon, 29 Jul 2024 10:50:24 +0000
Message-ID: <330758.r2204592318@nixpkgs.nixlore.dev>
In-Reply-To: <330758@nixpkgs.nixlore.dev>
References: <330758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330758#pullrequestreview-2204592318
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Incredible work, thank you for going above and beyond to upstream this! I hope https://github.com/NixOS/nixpkgs/pull/330725 can help you if you need to do any more manual conversions like this…

Result of `nixpkgs-review pr 330758` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- nixpkgs-manual
- python311Packages.pyexcel-ods
- python311Packages.pyexcel-ods.dist
- python311Packages.pyexcel-xls
- python311Packages.pyexcel-xls.dist
- python312Packages.pyexcel-ods
- python312Packages.pyexcel-ods.dist
- python312Packages.pyexcel-xls
- python312Packages.pyexcel-xls.dist

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
