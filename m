From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strictdoc: 0.0.58 -> 0.9.1
Date: Wed, 02 Jul 2025 10:23:05 +0000
Message-ID: <418354.c3027308230@nixpkgs.nixlore.dev>
In-Reply-To: <418354@nixpkgs.nixlore.dev>
References: <418354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418354#issuecomment-3027308230
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, no response from upstream. 

@emilazy, do you have thoughts about the workaround that this PR proposes? I'm not fond of it, but it would at least get us an Apache-2.0 `strictdoc` package. `html2pdf4doc` is so niche it's probably not going to be used outside of `strictdoc` anyway and if some project decides to use it they can negotiate the license themselves.
