From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: fix update script
Date: Sun, 10 Dec 2023 12:32:33 +0000
Message-ID: <273323.c1848952159@nixpkgs.nixlore.dev>
In-Reply-To: <273323@nixpkgs.nixlore.dev>
References: <273323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273323#issuecomment-1848952159
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running `update.sh` results in a couple of dependencies being updated but `gemset.nix` fails to include `dependencies = ["mini_portile2" "racc"];` to nokogiri. adding this i get a working msfconsole:
https://github.com/NixOS/nixpkgs/pull/273337
it seems that only updating the metasploit package itself was not enough for this patch-release.
