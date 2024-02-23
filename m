From: "takac" <takac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codefresh: init at 0.87.3
Date: Fri, 23 Feb 2024 11:29:07 +0000
Message-ID: <290861.c1961163565@nixpkgs.nixlore.dev>
In-Reply-To: <290861@nixpkgs.nixlore.dev>
References: <290861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290861#issuecomment-1961163565
X-GitHub-Login: takac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had an issue running the tests `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` which I couldn't solve, seemed to be an issue with generating the name. 
Any help appreciated. 

EDIT: I've discovered pkgs/by-name/README.md, will update the PR accordingly.
