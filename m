From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: fix build
Date: Sun, 11 Feb 2024 06:58:45 +0000
Message-ID: <287927.c1937453657@nixpkgs.nixlore.dev>
In-Reply-To: <287927@nixpkgs.nixlore.dev>
References: <287927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287927#issuecomment-1937453657
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 287927` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist

  6 packages built:

- mitmproxy (python311Packages.mitmproxy)
- mitmproxy.dist (python311Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- wapiti
- wapiti.dist

I'll try building on darwin now
