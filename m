From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: rename bin
Date: Sun, 12 May 2024 14:02:55 +0000
Message-ID: <309570.c2106257197@nixpkgs.nixlore.dev>
In-Reply-To: <309570@nixpkgs.nixlore.dev>
References: <309570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309570#issuecomment-2106257197
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... well it is the intended command to be used?

Yes but `meta.mainProgram` is used programmatically by `nix run` and `lib.getExe`

no user should run `meta.mainProgram` manually

It's just for the off chance that something doesn't resolve symlinks properly
