From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.transformers: 4.46.3 -> 4.47.0
Date: Sat, 07 Dec 2024 00:37:28 +0000
Message-ID: <362247.c2524704236@nixpkgs.nixlore.dev>
In-Reply-To: <362247@nixpkgs.nixlore.dev>
References: <362247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362247#issuecomment-2524704236
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has sadly brought a darwin regression. `accelerate` (and others I fear) now fail to import with:
```
No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package
```

Reported upstream: https://github.com/huggingface/transformers/issues/35129
