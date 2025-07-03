From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 10:32:23 +0000
Message-ID: <411958.c3031757800@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031757800
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general I agree with that, but isn't it kind of pointless to enable NUMA support, when the only machines it passes on are machines with only a single NUMA node, so they can't make use of it at all? The only system we tested this on which actually would benefit from it, is the one that it failed on...

Also consider that this prevents *further* testing, on such machines.
