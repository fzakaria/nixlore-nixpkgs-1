From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Thu, 05 Jun 2025 19:36:25 +0000
Message-ID: <413785.c2945868675@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#issuecomment-2945868675
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think @aspauldingcode meant the home-manager option [`programs.vscode.enable`](https://home-manager-options.extranix.com/?query=&release=master), which currently accepts derivations such as vscode and vscodium. While I haven't tested that myself, it seems that it should be compatible.

It currently also accepts Cursor
https://github.com/nix-community/home-manager/blob/13a45ede6c17b5e923dfc18a40a3f646436f4809/modules/programs/vscode.nix#L32
