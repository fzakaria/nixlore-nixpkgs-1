From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `llvmPackages_17.clang`: `clang` 17 cannot locate C++ std headers
Date: Wed, 13 Dec 2023 21:14:18 +0000
Message-ID: <273875.c1854710150@nixpkgs.nixlore.dev>
In-Reply-To: <273875@nixpkgs.nixlore.dev>
References: <273875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273875#issuecomment-1854710150
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried it myself and it doesn't help. But I found this related upstream bug: https://github.com/llvm/llvm-project/issues/61006
