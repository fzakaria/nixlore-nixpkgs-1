From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch: 2.7.0 -> 2.7.1
Date: Sun, 08 Jun 2025 22:02:22 +0000
Message-ID: <414066.c2954295992@nixpkgs.nixlore.dev>
In-Reply-To: <414066@nixpkgs.nixlore.dev>
References: <414066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414066#issuecomment-2954295992
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `python3Packages.torch.tests.compileCpu` failure on darwin should be fixable? By conditionally adding `llvmPackages.openmp`.

Yes good idea. This is unrelated to this update though, so maybe we can merge it anyway.
I'll be investigating the issue in #415008.
