From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: Make `~/.ssh/authorized_keys` optional in AuthorizedKeysFiles
Date: Fri, 03 May 2024 20:15:38 +0000
Message-ID: <279894.c2093701544@nixpkgs.nixlore.dev>
In-Reply-To: <279894@nixpkgs.nixlore.dev>
References: <279894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279894#issuecomment-2093701544
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reply, I'll just make `authorizedKeysInHomedir` default to true on Darwin to avoid the previous eval issue
