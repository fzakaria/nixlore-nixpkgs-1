From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: fix nvim-treesitter grammars update
Date: Mon, 16 Oct 2023 13:48:36 +0000
Message-ID: <261391.c1764524903@nixpkgs.nixlore.dev>
In-Reply-To: <261391@nixpkgs.nixlore.dev>
References: <261391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261391#issuecomment-1764524903
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it could be due to the black formatter.

No, code that was in the root scope was placed in a function.
Thus, raw strings were wrongly indented.
