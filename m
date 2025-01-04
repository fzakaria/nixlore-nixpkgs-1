From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffi: use darwin.libffi on Darwin
Date: Sat, 04 Jan 2025 20:35:17 +0000
Message-ID: <360920.r2530788973@nixpkgs.nixlore.dev>
In-Reply-To: <360920@nixpkgs.nixlore.dev>
References: <360920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360920#pullrequestreview-2530788973
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream seems ambivalent about Darwin and it’s caused problems with e.g. Python’s CFFI, so I think this is the way to go.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
