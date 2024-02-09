From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scala-cli fails to build projects when using the --jvm argument
Date: Fri, 09 Feb 2024 22:43:00 +0000
Message-ID: <287268.c1936700167@nixpkgs.nixlore.dev>
In-Reply-To: <287268@nixpkgs.nixlore.dev>
References: <287268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287268#issuecomment-1936700167
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't know much about the implementation of scala-cli so I won't be able to assist that easily.

I would suggest that you try to do this on a non-Nix install (perhaps in Docker or a VM) and see if it's a scala-cli issue. If it works, we'll have to look into how exactly it prepares that path and why it's missing in a Nix install.
