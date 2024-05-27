From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: elmPackage.elm
Date: Mon, 27 May 2024 15:35:38 +0000
Message-ID: <297775.c2133709801@nixpkgs.nixlore.dev>
In-Reply-To: <297775@nixpkgs.nixlore.dev>
References: <297775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2133709801
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk, yeah, it's either [hs-certificate](https://github.com/haskell-tls/hs-certificate/blob/ed8af1e0faeb1332f15a02f02c7f4acfee76bc0e/x509-system/System/X509/MacOS.hs#L22) or [crypton-certificate](https://github.com/kazu-yamamoto/crypton-certificate/blob/a91c3f4bd8ccbbb0568f41e185a0329855a05b90/x509-system/System/X509/MacOS.hs#L22).

UPD: sorry, should've read the previous messages 😂
> I guess this likely comes from haskell-tls (from what @tonn said) https://github.com/haskell-tls/hs-certificate/blob/ed8af1e0faeb1332f15a02f02c7f4acfee76bc0e/x509-system/System/X509/MacOS.hs#L22
