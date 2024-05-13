From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.66.0 -> 1.66.1
Date: Mon, 13 May 2024 16:39:52 +0000
Message-ID: <310446.c2108172720@nixpkgs.nixlore.dev>
In-Reply-To: <310446@nixpkgs.nixlore.dev>
References: <310446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310446#issuecomment-2108172720
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wahjava Can you take care of the backport?

@drupol Unfortunately, due to lack of Go 1.22 in release-23.11 branch, it can't be backported without bringing Go 1.22 as well.
