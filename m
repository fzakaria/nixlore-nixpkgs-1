From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua dependencies not seen for vim plugins built with buildNeovimPlugin
Date: Mon, 15 Jul 2024 09:09:40 +0000
Message-ID: <318925.c2228031817@nixpkgs.nixlore.dev>
In-Reply-To: <318925@nixpkgs.nixlore.dev>
References: <318925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318925#issuecomment-2228031817
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed now that the PR reaches nixos-unstable \o/
The listing of propagatedbuildinputs in the packpath dir lets us wrap neovim with plugin executable dependencies too though that's not done yet.
