From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch: 2.7.0 -> 2.7.1
Date: Sat, 07 Jun 2025 19:01:36 +0000
Message-ID: <414066.c2952880783@nixpkgs.nixlore.dev>
In-Reply-To: <414066@nixpkgs.nixlore.dev>
References: <414066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414066#issuecomment-2952880783
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `python3Packages.torch.tests.compileCpu` failure on darwin should be fixable? By conditionally adding `llvmPackages.openmp`.
