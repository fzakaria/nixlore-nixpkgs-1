From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcphub.nvim: start at 3.3.0
Date: Thu, 12 Jun 2025 18:53:03 +0000
Message-ID: <390406.c2967851114@nixpkgs.nixlore.dev>
In-Reply-To: <390406@nixpkgs.nixlore.dev>
References: <390406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390406#issuecomment-2967851114
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking into mcphub.nvim and when I noticed the use of a typescript program, I checked if it was available in nixpkgs and found this.

> This depends on a global npm package. Would this be enough to make the pluing available or should i create a non generated function that have node and that package globally installed?

If we dont provide this, then there is little interest of providing this via nixpkgs IMHO. There are plenty examples in vim/overrides.nix of programs that required their own executable (often rust) so feel free to reopen with the executable.
