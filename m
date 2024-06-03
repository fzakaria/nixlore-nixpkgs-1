From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Mon, 03 Jun 2024 10:08:29 +0000
Message-ID: <309025.c2144806354@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2144806354
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  apparently, the darwin builders' configuration pull in the OpenSSH NixOS module, but their configuration is also not supposed to depend on stateVersion (and a check enforces that)

Maybe this is something to be sorted out with the infra team?
stateVersion is there for disruptive changes like this and this seems solvable to me.
