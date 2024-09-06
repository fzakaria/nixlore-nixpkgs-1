From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Fri, 06 Sep 2024 14:00:20 +0000
Message-ID: <309662.c2334124383@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2334124383
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried removing it and am received with the error `Failed to load workspaces.` When you say I need to run `zed-editor.fhs` you mean running the `./result/bin/zed` right?

Either `nix-build -A zed-editor.fhs && result/bin/zed` or `nix run .#zed-editor.fhs`, yes (they're essentially doing the same)
