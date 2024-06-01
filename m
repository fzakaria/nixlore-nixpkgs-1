From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: make systemd service wait for BIND to be ready
Date: Sat, 01 Jun 2024 23:06:44 +0000
Message-ID: <316139.c2143621988@nixpkgs.nixlore.dev>
In-Reply-To: <316139@nixpkgs.nixlore.dev>
References: <316139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316139#issuecomment-2143621988
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure there is a way to keep `named` running in the foreground (the `-f` option that I'm removing in this PR) but then there is no way to know when it finished starting. As far as I know waiting for it to fork is the only way to know when it's ready.
