From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add --no-ssh-tty flag
Date: Mon, 14 Oct 2024 19:20:21 +0000
Message-ID: <339388.r2367438411@nixpkgs.nixlore.dev>
In-Reply-To: <339388@nixpkgs.nixlore.dev>
References: <339388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339388#pullrequestreview-2367438411
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks pretty good to me, but the name literally looks like sh*tty, so either we decide to keep the easter egg or maybe rename to `--ssh-no-tty`. Your call :D

- [x] docs
- [ ] tests
  - nixos-rebuild tests are rather slow and heavy, so may not be worth testing a simple flag

Reviewed-by: roberth <roberth@users.noreply.github.com>
