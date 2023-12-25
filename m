From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Mon, 25 Dec 2023 16:02:41 +0000
Message-ID: <276662.c1869038175@nixpkgs.nixlore.dev>
In-Reply-To: <276662@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#issuecomment-1869038175
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

This gives me `1 package failed to build:` `libbytesize` but [does not provide any reason or details](https://dump.cy.md/84c8f3c3ad05a729cfbe694b2c66c478/15%3A25%3A14-upload.txt). Since I can't reproduce this locally any way I try, and the tool refuses to elaborate, I am forced to conclude that the tool is faulty. https://github.com/Mic92/nixpkgs-review/issues/200 seems to be the relevant bug report.
