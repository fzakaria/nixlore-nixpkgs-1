From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.grug-far-nvim: init at 20250304
Date: Tue, 04 Mar 2025 22:41:20 +0000
Message-ID: <387099.c2699142750@nixpkgs.nixlore.dev>
In-Reply-To: <387099@nixpkgs.nixlore.dev>
References: <387099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387099#issuecomment-2699142750
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some progress but still not there yet:

Errors I've seen:
- Different `text` cell at line 1 column 42. Reference: " ". Observed: "".
- Different `attr` cell at line 2 column 42. Reference: "3". Observed: "0"

Its CI runs against neovim 0.10.1 but nixpkgs uses 0.10.4, so it could
be an explanation. Also it seems to add the full "mini" pluginsuite to
the rtp, which could change neovim default (I dont about mini).
