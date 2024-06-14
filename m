From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Fri, 14 Jun 2024 12:07:27 +0000
Message-ID: <319053.c2167883012@nixpkgs.nixlore.dev>
In-Reply-To: <319053@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2167883012
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more work to package the OpenVINO and PaddlePaddle versions of this package too — wasn't that hard. Only complication is that PaddlePaddle only works on 3.9 and 3.10, and it depends on OpenSSL 1.1, which is insecure. But that's a problem for a different day...
