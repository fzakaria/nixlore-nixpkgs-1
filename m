From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Wed, 25 Oct 2023 19:46:55 +0000
Message-ID: <263111.c1779946222@nixpkgs.nixlore.dev>
In-Reply-To: <263111@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#issuecomment-1779946222
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds, just the install script needs a little bit of tweaking. I can't really debug it since I don't have a suitable Darwin machine.

In this case I think that you should either mark the darwin platform as broken, or simply remove the darwin support for now, until someone figures out how to fix it.
