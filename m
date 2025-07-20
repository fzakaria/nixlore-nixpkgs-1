From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Sun, 20 Jul 2025 14:55:20 +0000
Message-ID: <421115.c3094584264@nixpkgs.nixlore.dev>
In-Reply-To: <421115@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#issuecomment-3094584264
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi Good catch. I should have rebased; now in staging bash is 5.3, but is still has "-std=c99" and long comment that is only relevant for 5.2. Want me to make another PR to remove that comment?

Please do! Otherwise I can give it a go tomorrow.
