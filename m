From: "dotrosedotnet" <dotrosedotnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] lastpass-cli: 1.3.4 -> 1.3.6
Date: Mon, 06 Nov 2023 16:00:14 +0000
Message-ID: <265657.c1795211878@nixpkgs.nixlore.dev>
In-Reply-To: <265657@nixpkgs.nixlore.dev>
References: <265657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265657#issuecomment-1795211878
X-GitHub-Login: dotrosedotnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cloned the nixpkgs repo,  and ran `  nix-shell -p nixpkgs-review --run "nixpkgs-review pr 265657"` inside.

It fixed the SSL certs and worked as expected!
