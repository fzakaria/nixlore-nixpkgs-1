From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Write config.toml not config
Date: Sun, 23 Jun 2024 21:12:47 +0000
Message-ID: <321095.c2185324993@nixpkgs.nixlore.dev>
In-Reply-To: <321095@nixpkgs.nixlore.dev>
References: <321095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321095#issuecomment-2185324993
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bummer, I would have expected ofborg or something to catch this. I would actually prefer dealing with the hash change instead of layering fixes/hacks. Especially if upstream rust is doing this then it would be easier to avoid papering over things like this.
