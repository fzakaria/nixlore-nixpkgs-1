From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My shells print spurious "10;rgb:ffff/ffff/ffff11;rgb:0000/0000/0000" sequences for no apparent reason
Date: Tue, 12 Mar 2024 17:15:07 +0000
Message-ID: <295359.c1992164693@nixpkgs.nixlore.dev>
In-Reply-To: <295359@nixpkgs.nixlore.dev>
References: <295359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295359#issuecomment-1992164693
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The similar issue has been resolved in https://github.com/tmux/tmux/issues/3852. It should be fixed in the next rxvt-unicode release, but you can apply this [patch](https://github.com/exg/rxvt-unicode/commit/417b540d6dba67d440e3617bc2cf6d7cea1ed968.diff), or use an override to update the rxvt-unicode to unstable.
