From: "dominicmeyer" <dominicmeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pcloud
Date: Sat, 08 Feb 2025 11:14:43 +0000
Message-ID: <380176.c2645007185@nixpkgs.nixlore.dev>
In-Reply-To: <380176@nixpkgs.nixlore.dev>
References: <380176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380176#issuecomment-2645007185
X-GitHub-Login: dominicmeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same errors for `idea-ultimate` and `gruvbox-plus-icons`. Checked all the recent commits, it seems like the issue was introduced at commit [ed9924b40db5e78b91bd8b6f8b48132de85b36c5](https://github.com/NixOS/nixpkgs/commit/ed9924b40db5e78b91bd8b6f8b48132de85b36c5), at least my issues where fixed by using the commit before. I assume llvm is used in a lot of packages, so this spreads to others. I sadly can't fix this, because I don't have knowledge about llvm, so maybe @RossComputerGuy or somebody else can fix it?
