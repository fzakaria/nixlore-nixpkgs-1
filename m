From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Sat, 06 Jul 2024 16:13:14 +0000
Message-ID: <320463.c2211809269@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2211809269
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petertriho Thanks, I didn't think of that!

With that said, how about using `makeWrapper` to disable the logger, so that we don't have to configure lsp clients differently when using this package with nix ?
