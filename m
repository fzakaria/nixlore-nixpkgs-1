From: "gorillamoe" <gorillamoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Wed, 11 Sep 2024 17:44:07 +0000
Message-ID: <332758.c2344308506@nixpkgs.nixlore.dev>
In-Reply-To: <332758@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#issuecomment-2344308506
X-GitHub-Login: gorillamoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Treesitter should load just on demand for now (if you're enabled treesitter= true via opts, otherwise it won't load at all and default to the internal parser).

So the problem should be fixed.
