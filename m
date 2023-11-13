From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadzinho: init at 0.4.1
Date: Mon, 13 Nov 2023 22:54:57 +0000
Message-ID: <264056.c1809264303@nixpkgs.nixlore.dev>
In-Reply-To: <264056@nixpkgs.nixlore.dev>
References: <264056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264056#issuecomment-1809264303
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cadzinho vendors SQLite 3.38.2. Perhaups it should be replaced with the nixpkgs package (we usually try to avoid vendored dependencies, but I'm not sure about SQLite specifically).

It vendors just 2 files (`src/sqlite3.[hc]`), perhaps for some reason, replacing with the nixpkgs package would require some Makefile patching. I think it doesn't make much sense in this case, extra maintenance cost.
