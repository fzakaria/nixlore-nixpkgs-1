From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: elmPackage.elm
Date: Wed, 24 Apr 2024 14:58:56 +0000
Message-ID: <297775.c2075154691@nixpkgs.nixlore.dev>
In-Reply-To: <297775@nixpkgs.nixlore.dev>
References: <297775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2075154691
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this likely comes from haskell-tls (from what @tonn said) https://github.com/haskell-tls/hs-certificate/blob/ed8af1e0faeb1332f15a02f02c7f4acfee76bc0e/x509-system/System/X509/MacOS.hs#L22
