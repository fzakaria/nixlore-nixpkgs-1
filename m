From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] openimageio: add patch for CVE-2024-40630
Date: Sat, 07 Sep 2024 16:27:03 +0000
Message-ID: <337514.r2288009258@nixpkgs.nixlore.dev>
In-Reply-To: <337514@nixpkgs.nixlore.dev>
References: <337514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337514#pullrequestreview-2288009258
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review happy on Linux x86_64, patch is small and the provided POC in the advisory is not reproducible with it.

Result of `nixpkgs-review pr 337514` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages built:

- blender
- blender-hip
- embree
- embree2
- materialx
- meshlab
- olive-editor
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- openusd
- osl
- python311Packages.openusd
- python311Packages.pymeshlab (python312Packages.pymeshlab)

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
