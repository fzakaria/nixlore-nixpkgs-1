From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.58 -> 0.9.59
Date: Sat, 21 Jun 2025 07:14:39 +0000
Message-ID: <418394.c2993389060@nixpkgs.nixlore.dev>
In-Reply-To: <418394@nixpkgs.nixlore.dev>
References: <418394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418394#issuecomment-2993389060
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting WEBKIT_DISABLE_DMABUF_RENDERER improves compatibility at the cost of performance. Shouldn't this be configured at the system level rather than handled during each packaging process?

This is why it was introduced: https://github.com/NixOS/nixpkgs/pull/372249#issuecomment-2593922850 and I agree with the reasoning as the program should work out of the box for users. But we can perhaps add a flag for those wishing to override this behaviour (and also a comment with what it does and why it was set).
