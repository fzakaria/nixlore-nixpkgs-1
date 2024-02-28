From: "dinhokusanagi" <dinhokusanagi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I can't compile my C++ program
Date: Wed, 28 Feb 2024 21:59:10 +0000
Message-ID: <291943.c1969990255@nixpkgs.nixlore.dev>
In-Reply-To: <291943@nixpkgs.nixlore.dev>
References: <291943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291943#issuecomment-1969990255
X-GitHub-Login: dinhokusanagi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With your help, I managed to use Python's dependencies through nix-shell, but I need other help, when I start the script from my production environment I start it like this: nix-shell --run 'name script.py' But it takes a long time to start because the nix-shell has to be accessed first. Is there a more direct way to run a script in the production environment without this delay?
