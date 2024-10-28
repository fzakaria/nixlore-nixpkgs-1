From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite, sqlite-analyzer: 3.46.1 -> 3.47.0, sqlite-rsync: init at 3.47.0
Date: Mon, 28 Oct 2024 10:25:53 +0000
Message-ID: <350406.c2441179066@nixpkgs.nixlore.dev>
In-Reply-To: <350406@nixpkgs.nixlore.dev>
References: <350406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350406#issuecomment-2441179066
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi This is missing the `sqlite3_rsync` tool, which is new in 3.47.0.
> 
> It should probably follow the recipe of `sqlite-analyzer`:

Thank you! Added your change as is as `sqlite-rsync: init at 3.47.0` on top.
