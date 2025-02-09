From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neotest: mark unbroken
Date: Sun, 09 Feb 2025 19:05:18 +0000
Message-ID: <380660.c2646520667@nixpkgs.nixlore.dev>
In-Reply-To: <380660@nixpkgs.nixlore.dev>
References: <380660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380660#issuecomment-2646520667
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly the tests pass, but ofborg treats it as a failure... lol 

Unless it's because of this at the start

`Cannot nix-instantiate `luaPackages.neotest.passthru.tests` because:
error: attribute 'tests' in selection path 'luaPackages.neotest.passthru.tests' not found`
