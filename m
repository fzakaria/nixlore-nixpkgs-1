From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix build in macOS sandbox
Date: Fri, 03 May 2024 16:00:34 +0000
Message-ID: <308830.c2093298759@nixpkgs.nixlore.dev>
In-Reply-To: <308830@nixpkgs.nixlore.dev>
References: <308830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308830#issuecomment-2093298759
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s for cross-compiling from macOS for Linux when `sandbox = true` in Nix config 😅
I was actually pleasantly surprised when that was the only thing that didn’t work when building somewhat [non-trivial package](http://github.com/tie-infra/dmatools).
