From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsautocomplete: doesn't attach to NixVim (neovim) since upgrade
Date: Thu, 23 Nov 2023 19:31:50 +0000
Message-ID: <269448.c1824846659@nixpkgs.nixlore.dev>
In-Reply-To: <269448@nixpkgs.nixlore.dev>
References: <269448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269448#issuecomment-1824846659
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just been testing it a bit as well and came to the same conclusion that it is an upstream problem. I reconfigured my nixvim to build the `fsautocomplete` from the nuget package and that one has the same issue.

How do I pin `fsautocomplete` in nixvim? 😅
