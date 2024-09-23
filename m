From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: fix latex rendering by providing local mathjax
Date: Mon, 23 Sep 2024 09:53:33 +0000
Message-ID: <343902.c2367735231@nixpkgs.nixlore.dev>
In-Reply-To: <343902@nixpkgs.nixlore.dev>
References: <343902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343902#issuecomment-2367735231
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No clue! Could also be cross site origin policy (but for local files?!). `pandoc`'s man page says `--mathjax` without an argument means it loads the mathjax script from cloudflare.
