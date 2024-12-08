From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rev -> tag, for pkgs I maintain, remove with lib
Date: Sun, 08 Dec 2024 13:56:16 +0000
Message-ID: <363056.c2525968982@nixpkgs.nixlore.dev>
In-Reply-To: <363056@nixpkgs.nixlore.dev>
References: <363056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363056#issuecomment-2525968982
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all: Separate commits for the with refactor and another one for rev -> tag.

Second: I don't think this justifies calling it "treewide" because you're not actually doing anything across the tree, just your packages.

Honestly, I don't really get the point of doing this; just change out rev for tag when you next update your packages. You can stuff a separate trivial refactor commit into the update PR too.

If you want to apply this sooner for some reason (I personally don't really get the urgency here), please contribute to making an actual tree-wide commit for this that also applies to your packages.
