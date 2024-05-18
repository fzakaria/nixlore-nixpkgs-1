From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix darwin build errors due to missing `IOKit` framework
Date: Sat, 18 May 2024 13:15:25 +0000
Message-ID: <312654.c2118822903@nixpkgs.nixlore.dev>
In-Reply-To: <312654@nixpkgs.nixlore.dev>
References: <312654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312654#issuecomment-2118822903
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 312654` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- rcp

  5 packages built:

- nufmt
- python311Packages.pystatgrab
- python311Packages.pystatgrab.dist
- python312Packages.pystatgrab
- python312Packages.pystatgrab.dist
