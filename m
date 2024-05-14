From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Tue, 14 May 2024 03:53:50 +0000
Message-ID: <302442.c2109229587@nixpkgs.nixlore.dev>
In-Reply-To: <302442@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#issuecomment-2109229587
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Everything seems to build fine now. Could someone actually test the plugin ?
> 
> I just set my flake to use your fork on the `neorg` branch, and upon calling `require('neorg').setup()`, I get
> 
> > Warning [neorg]: lua-utils not found. If you're just installing the plugin, ignore this message, when in doubt run `:Lazy build neorg`. If you're not on lazy please rerun the build scripts.
> 
> So I think we need to wait for @teto's fix.

Isn't staging-next(which I'm assuming what you're referring to) already merged?
