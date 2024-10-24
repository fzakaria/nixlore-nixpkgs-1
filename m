From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: update grammars
Date: Thu, 24 Oct 2024 21:04:21 +0000
Message-ID: <349987.c2436335286@nixpkgs.nixlore.dev>
In-Reply-To: <349987@nixpkgs.nixlore.dev>
References: <349987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349987#issuecomment-2436335286
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @khaneliman I thought this is like vim generated file in which plugins need to be initialized. Is there a different procedure to add grammars?

The vim generated file is also an auto generated file that would get overwritten on the update script, too. But, you add a definition to a source file that tells the updater how to generate the same thing you might initialize manually if you don't want to run the updater script.
