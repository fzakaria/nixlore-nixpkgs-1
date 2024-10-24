From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: use lore URL for netfilter fix, remove linux 6.10 (EOL)
Date: Thu, 24 Oct 2024 10:28:41 +0000
Message-ID: <350757.c2434897738@nixpkgs.nixlore.dev>
In-Reply-To: <350757@nixpkgs.nixlore.dev>
References: <350757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350757#issuecomment-2434897738
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if "shouldn't" is good enough if there's an alternative. @alyssais what's your opinion on this?

Not fussed but lore is probably slightly better until it's in mainline as long as the diff is the same, especially since we could then use fetchurl.
