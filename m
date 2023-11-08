From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive commands make4ht, tex4ebook fail to process images
Date: Wed, 08 Nov 2023 20:26:49 +0000
Message-ID: <265880.c1802600496@nixpkgs.nixlore.dev>
In-Reply-To: <265880@nixpkgs.nixlore.dev>
References: <265880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265880#issuecomment-1802600496
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS: I'll try slip an extra `rungs` link in the 23.05 `texlive.combine`, since 23.11 is still some time away. (It should be enough to add `rungs` to the loop that reads from `scripts.lst` – not in `scripts.lst` directly as it would cause a useless rebuild – so if somebody has a moment to do it before me, go ahead!)
