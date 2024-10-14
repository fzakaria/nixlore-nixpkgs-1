From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: 0.23.0 -> 0.24.3
Date: Mon, 14 Oct 2024 13:29:47 +0000
Message-ID: <346198.c2411280934@nixpkgs.nixlore.dev>
In-Reply-To: <346198@nixpkgs.nixlore.dev>
References: <346198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346198#issuecomment-2411280934
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to github search? This checks the default branch only; unless I am very mistaken I don't think staging has these changes. Not when I checked out staging locally (and my rebase tip was more recent than this branch's). Otherwise no diff would even be shown in github on my pr

Just browsing the file tree from different branches you can see them in staging. Staging gets master merged in frequently. 

https://github.com/NixOS/nixpkgs/blob/a445289eb9bae7534650b23a5796c6aa3565e678/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-wing.json#L2 
https://github.com/NixOS/nixpkgs/blob/a445289eb9bae7534650b23a5796c6aa3565e678/pkgs/development/tools/parsing/tree-sitter/update.nix#L424-L427
