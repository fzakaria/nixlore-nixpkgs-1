From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-review: 2.13.1 -> 2.13.2
Date: Mon, 24 Feb 2025 11:29:17 +0000
Message-ID: <384650.c2678142064@nixpkgs.nixlore.dev>
In-Reply-To: <384650@nixpkgs.nixlore.dev>
References: <384650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384650#issuecomment-2678142064
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this locally comparing with master and it seems this doesn't introduce any regression. The failures reported exist independent of this and will need to be addressed separately. I think this regressed at similar point as elm-land.
