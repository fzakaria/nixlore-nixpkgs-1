From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vdrift-bin: game does not start
Date: Sun, 21 Jan 2024 22:54:11 +0000
Message-ID: <282647.c1902793473@nixpkgs.nixlore.dev>
In-Reply-To: <282647@nixpkgs.nixlore.dev>
References: <282647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282647#issuecomment-1902793473
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `vdrift` installed with the package `vdrift` works. It seems as if the game data is missing for `vdrift-bin`.

Not a bug, `vdrift-bin` is only the game code, while `vdrift` package is the game code + the data.
