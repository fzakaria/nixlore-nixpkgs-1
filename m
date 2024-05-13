From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix `x86_64-darwin` build
Date: Mon, 13 May 2024 22:42:50 +0000
Message-ID: <311470.c2108925366@nixpkgs.nixlore.dev>
In-Reply-To: <311470@nixpkgs.nixlore.dev>
References: <311470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311470#issuecomment-2108925366
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why `iconv` is there instead of `libiconv`. Instead of the fix in this PR, would replacing `iconv` with `libiconv` help?
