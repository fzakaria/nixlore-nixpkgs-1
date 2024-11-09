From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sat, 09 Nov 2024 13:49:35 +0000
Message-ID: <352277.c2466223594@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2466223594
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should strive to remove nvimRequireCheckHook rather than improve it. There are several plugins that have busted tests which we dont run (rest.nvim/neorg etc) . With https://github.com/NixOS/nixpkgs/issues/352738 and https://github.com/NixOS/nixpkgs/issues/352742 we will have envrionments where we can run the tests instead of the `nvimRequireCheckHook` bandaid. If other maintainers want to merge this I am ok but I am against it. I am also afraid of false negatives.
