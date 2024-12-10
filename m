From: "poliorcetics" <poliorcetics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: clear executable cache after entering chroot
Date: Tue, 10 Dec 2024 10:36:53 +0000
Message-ID: <355269.c2531169611@nixpkgs.nixlore.dev>
In-Reply-To: <355269@nixpkgs.nixlore.dev>
References: <355269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355269#issuecomment-2531169611
X-GitHub-Login: poliorcetics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed working on my use case, I don't get the "X not in PATH" error with this MR and I get it on regular nixpkgs
