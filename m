From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Thu, 15 Aug 2024 20:47:26 +0000
Message-ID: <334674.c2292209473@nixpkgs.nixlore.dev>
In-Reply-To: <334674@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#issuecomment-2292209473
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is supposed to be a by-name treewide migration soon^tm but it has been postponed due to all the other stuff going on. If you want to be able to invoke the nixpkgs merge bot on r-ryantm bump PRs, then you can migrate your packages to by-name, otherwise there is no need. 

New packages must go in by-name, but that does not apply to new python modules
