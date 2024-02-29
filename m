From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: x86_64-unknown-linux-gnu-nolibc-gcc with `hostPlatform` and `buildPlatform` gcc arch set
Date: Thu, 29 Feb 2024 15:41:13 +0000
Message-ID: <291271.c1971410782@nixpkgs.nixlore.dev>
In-Reply-To: <291271@nixpkgs.nixlore.dev>
References: <291271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291271#issuecomment-1971410782
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unsetting buildPlatform but leaving hostPlatform set also seems to work around it
My arch is znver3 with same results
