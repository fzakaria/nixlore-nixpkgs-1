From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: Make `~/.ssh/authorized_keys` optional in AuthorizedKeysFiles
Date: Sat, 04 May 2024 11:23:23 +0000
Message-ID: <279894.c2094127248@nixpkgs.nixlore.dev>
In-Reply-To: <279894@nixpkgs.nixlore.dev>
References: <279894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279894#issuecomment-2094127248
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ, @mkg20001, any opinions on merging this with `authorizedKeysInHomedir` unconditionally false-by-default, since there doesn't seem to be a way to depend on `stateVersion` ?
