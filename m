From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pretalx: add a few plugins
Date: Wed, 15 May 2024 11:44:54 +0000
Message-ID: <311916.c2112311626@nixpkgs.nixlore.dev>
In-Reply-To: <311916@nixpkgs.nixlore.dev>
References: <311916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311916#issuecomment-2112311626
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you copy the plugin logic from pretix and scope them into `pretalx.plugins` instead of at top-level? Then we would pass the correct scope via our own `callPackage`. And we should also expose a module option.

If that sounds like too much work for you right now, I can put in the work instead.
