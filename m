From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Thu, 05 Jun 2025 11:41:55 +0000
Message-ID: <413785.c2943847375@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#issuecomment-2943847375
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @aspauldingcode meant the home-manager option [`programs.vscode.enable`](https://home-manager-options.extranix.com/?query=&release=master), which currently accepts derivations such as vscode and vscodium.  While I haven't tested that myself, it seems that it should be compatible.
