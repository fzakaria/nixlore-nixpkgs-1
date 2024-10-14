From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.premailer: drop nose dependency
Date: Mon, 14 Oct 2024 17:13:47 +0000
Message-ID: <330702.c2411820016@nixpkgs.nixlore.dev>
In-Reply-To: <330702@nixpkgs.nixlore.dev>
References: <330702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330702#issuecomment-2411820016
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it’s been broken for this long, then perhaps we should simply drop it. The only user in‐tree is `paddleocr`, for which it is an optional dependency for [one module](https://github.com/PaddlePaddle/PaddleOCR/blob/af75f436a3834fe652c65dbde57b823c2dcc2f52/ppstructure/table/tablepyxl/tablepyxl.py#L87-L110). I think we could live without it. Or, of course, we could just skip the test and let it be broken. Since this PR has gone inactive, @pyrox0 do you want to open a new one with whatever approach you feel is best?
