From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-terminal-exec: init module
Date: Thu, 02 May 2024 19:30:23 +0000
Message-ID: <303225.r2036726852@nixpkgs.nixlore.dev>
In-Reply-To: <303225@nixpkgs.nixlore.dev>
References: <303225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303225#pullrequestreview-2036726852
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux.
This works as expected. Interestingly, the launched terminal inherits environment variables of the parent. That makes sense for a lot of things, and i suppose it is within spec. I was just a little surprised to see `xdg-terminal` keeping my environment variables whereas any `xdg-open` that opens a terminal (e.g. nvim on a text file) with `xdg.portal.xdgOpenUsePortal = true;` would reset my env vars to the global session.

I do advise to fix the merge issues though...

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
