From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.53.3 -> 3.4.0
Date: Sun, 22 Jun 2025 14:30:39 +0000
Message-ID: <417877.c2994247941@nixpkgs.nixlore.dev>
In-Reply-To: <417877@nixpkgs.nixlore.dev>
References: <417877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417877#issuecomment-2994247941
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master & added `__darwinAllowLocalNetworking = true;` which should hopefully fix darwin for go-mockery.

I'm a bit confused as to why the opencloud build is failing though. I guess I could roll `go-mockery_2` back to `2.53.3`? :shrug:
