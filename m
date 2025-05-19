From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Mon, 19 May 2025 15:24:53 +0000
Message-ID: <407768.c2891437477@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2891437477
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also are you sure the toml file takes precedence? I'm fairly certain it's not supposed to. ENV should still override.
