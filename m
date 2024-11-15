From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: Add Update on Shutdown
Date: Fri, 15 Nov 2024 21:33:12 +0000
Message-ID: <354443.c2479964541@nixpkgs.nixlore.dev>
In-Reply-To: <354443@nixpkgs.nixlore.dev>
References: <354443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354443#issuecomment-2479964541
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll also want to rebase this branch onto [format_upgrade](https://github.com/liberodark/nixpkgs/tree/format_upgrade), so that the reformatting commit is separate from the functional change commit.

A NixOS test or two might also be useful, considering how disruptive a surprise reboot could be.
