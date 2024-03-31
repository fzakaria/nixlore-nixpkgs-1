From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddlepaddle: mark as `sourceProvenance` `binaryNativeCode`
Date: Sun, 31 Mar 2024 04:43:39 +0000
Message-ID: <296529.c2028552589@nixpkgs.nixlore.dev>
In-Reply-To: <296529@nixpkgs.nixlore.dev>
References: <296529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296529#issuecomment-2028552589
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since paddlepaddle works on neither Python 3.11 nor 3.12 I suggest we remove it. The reverse dependency unstructured-api (which I assume is the only reason for paddlepaddle's existence) also doesn't evaluate because of that. Btw the same problem exists on 23.11 and there are no open issues about it, so I don't think these packages are seeing any use.
