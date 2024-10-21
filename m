From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: make patches unconditional
Date: Mon, 21 Oct 2024 18:50:52 +0000
Message-ID: <350297.c2427473545@nixpkgs.nixlore.dev>
In-Reply-To: <350297@nixpkgs.nixlore.dev>
References: <350297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350297#issuecomment-2427473545
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was worried about the bootstrapping impact of doing that.  We don't _need_ an autoreconf except for Darwin, so I think maybe it's better not to, even though it's a bit weird that the patch gets applied with no autoreconf on other platforms?
