From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Mon, 23 Jun 2025 18:08:42 +0000
Message-ID: <380842.r2951016624@nixpkgs.nixlore.dev>
In-Reply-To: <380842@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#pullrequestreview-2951016624
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>aarch64

Upstream has the issue. https://github.com/crystal-lang/crystal/issues/12299

So, how about adding an input `withRepl ? stdenv.hostPlatform.isx86_64`
