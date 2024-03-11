From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lua51Packages.nfd` is broken
Date: Mon, 11 Mar 2024 16:21:10 +0000
Message-ID: <295022.c1988844405@nixpkgs.nixlore.dev>
In-Reply-To: <295022@nixpkgs.nixlore.dev>
References: <295022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295022#issuecomment-1988844405
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. could you provide a replication command that doesn't involve re-downloading the entirety of nixpkgs?  i'm dealing with rural internet here.
2. `pkgs.lua` is an alias for `pkgs.lua5_2`.  it should not be mixed with `lua51Packages`.
3. it's unlikely the breaking change was in nfd, the lua ecosystem on nixpkgs has been undergoing a lot of changes, and a fair few things have been getting broken in the process.
