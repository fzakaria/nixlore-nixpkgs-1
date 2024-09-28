From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Sat, 28 Sep 2024 22:06:42 +0000
Message-ID: <339050.c2381006954@nixpkgs.nixlore.dev>
In-Reply-To: <339050@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#issuecomment-2381006954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, we're missing at least `setresuid` in the syscall filter.
