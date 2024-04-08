From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages_5.rocblas
Date: Mon, 08 Apr 2024 17:44:41 +0000
Message-ID: <302412.c2043318215@nixpkgs.nixlore.dev>
In-Reply-To: <302412@nixpkgs.nixlore.dev>
References: <302412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302412#issuecomment-2043318215
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! That PR looks exactly what I need. Fixes both issue with options not been usable by dropping those GPU buckets for Tensile, and also set  switches lazy-loading off by default.  
I should have spent more effort looking through both issues and PRs.

> Could you also use ROCm 6.0 if we had that fix?

I could, once it will be in stable release. Right now I'm on NixOS 23.11 which still have only 5.x. But 1-2 months we are going to have 23.05, as I understand.  
Once PR is merged in unstable I might be able to pull it in parallel with stable nixpkgs. Likely it will be better to trade disk space for duplicated packages instead of getting my home build taking ~5h :smile: 

P.S. Thank you for maintaining these packages.
