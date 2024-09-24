From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages, vimPlugins: update on 2024-09-24
Date: Tue, 24 Sep 2024 15:08:28 +0000
Message-ID: <343814.c2371583621@nixpkgs.nixlore.dev>
In-Reply-To: <343814@nixpkgs.nixlore.dev>
References: <343814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343814#issuecomment-2371583621
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only tested against C#. I can try a java project I recently had to run tests on.

Revisiting this again today. C# project fails with those errors, a java project I opened works fine. Both work fine if I only pull out the vimPlugins.neotest update. Still haven't found what broke the `vimPlugins.nvim-treesitter.passthru.tests.check-queries` check..
