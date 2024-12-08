From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unl0kr for ZFS encryption
Date: Sun, 08 Dec 2024 11:00:48 +0000
Message-ID: <319449.c2525618541@nixpkgs.nixlore.dev>
In-Reply-To: <319449@nixpkgs.nixlore.dev>
References: <319449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319449#issuecomment-2525618541
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue is not related with unl0kr but with systemd, since the unl0kr module literally just uses a bog standard password agent and it just does what systemd asks.

It didn't need any patches for unlocking bcachefs, for instance.
