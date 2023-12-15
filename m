From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.sniprun: 1.3.8 -> 1.3.9
Date: Fri, 15 Dec 2023 16:56:53 +0000
Message-ID: <274470.c1858185286@nixpkgs.nixlore.dev>
In-Reply-To: <274470@nixpkgs.nixlore.dev>
References: <274470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274470#issuecomment-1858185286
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to find the tests for sg.nvim but sniprun has some. For the next update, could you try to run its tests plz ? 
These plugins tend not to have releases (sniprun being the exception) and people use them with arbitrary nvims so it's nice to be able to run the tests for them.

I am trying to run the tests for plugins that use nvim as lua interpreter too for instance.
