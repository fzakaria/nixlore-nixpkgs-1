From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add vimPlugins.{nvzone-menu,nvzone-minty,nvzone-volt}
Date: Tue, 19 Nov 2024 10:51:55 +0000
Message-ID: <357120.c2485354639@nixpkgs.nixlore.dev>
In-Reply-To: <357120@nixpkgs.nixlore.dev>
References: <357120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357120#issuecomment-2485354639
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what's sad is that I've uploaded some of these packages to luarocks.org so we could have dependency detection for free. I wont ask you to nixify those lua dependencies because it's a bit complex at the moment but with something like 
 https://github.com/NixOS/nixpkgs/pull/344320 it could get easier. Hopefully someone can resume that work.
