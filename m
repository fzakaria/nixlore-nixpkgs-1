From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-repl: remove
Date: Thu, 28 Dec 2023 02:10:31 +0000
Message-ID: <277185.c1870758039@nixpkgs.nixlore.dev>
In-Reply-To: <277185@nixpkgs.nixlore.dev>
References: <277185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277185#issuecomment-1870758039
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually entry is added when package is removed, in this case package was removed in 2018. Users had many years to adjust.

perhaps we can move `throw` into aliases, but just given how old this is, i don't think its worth it.
