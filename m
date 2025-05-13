From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_11_0.autoAddCudaCompatRunpath.libcudaPath: fix the eval
Date: Tue, 13 May 2025 19:47:38 +0000
Message-ID: <406668.c2877764260@nixpkgs.nixlore.dev>
In-Reply-To: <406668@nixpkgs.nixlore.dev>
References: <406668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406668#issuecomment-2877764260
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi If I may ask, how did you even find this if you're not just blanket evaling everything while allowing broken and unsupported platforms?

I blanket-eval everything :) https://trofi.github.io/posts/309-listing-all-nixpkgs-packages.html

I usually run `./all-attrs-iter.bash -I nixpkgs=~/n --arg maxDepth 4 --arg verbose 3 --arg ignoreDrvAttrs false --arg stepLimit 10000` daily. Current script: https://github.com/trofi/nixpkgs-overlays/blob/main/lib/all-attrs-iter.bash
