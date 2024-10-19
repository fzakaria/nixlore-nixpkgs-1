From: "noamsto" <noamsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: `withNodeJs` regressed
Date: Sat, 19 Oct 2024 16:06:18 +0000
Message-ID: <349496.c2424023917@nixpkgs.nixlore.dev>
In-Reply-To: <349496@nixpkgs.nixlore.dev>
References: <349496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349496#issuecomment-2424023917
X-GitHub-Login: noamsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I relay on Node present in the path for few plugins.
I actually use neovim with home-manager and let lazy manage the plugins, I know it's not the nix-way but it used to work fine (most of the time :D) until the latest change.

I'll try the WA and hopefully it will be resolved later.
