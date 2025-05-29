From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Thu, 29 May 2025 12:19:49 +0000
Message-ID: <411966.c2919229601@nixpkgs.nixlore.dev>
In-Reply-To: <411966@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#issuecomment-2919229601
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the only question remains is: Do we actually want this? That's because doing `postgresql.overrideAttrs (prev: { configureFlags = prev.configureFlags ++ [ "--with-blocksize=16" "--with-wal-blocksize=16" ]; })` will do the same thing, right?
