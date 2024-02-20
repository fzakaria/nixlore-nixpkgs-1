From: "johnnywalker" <johnnywalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use --pipe instead of --pty in systemd-run
Date: Tue, 20 Feb 2024 18:28:18 +0000
Message-ID: <263360.c1954821253@nixpkgs.nixlore.dev>
In-Reply-To: <263360@nixpkgs.nixlore.dev>
References: <263360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263360#issuecomment-1954821253
X-GitHub-Login: johnnywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this change for while now with EC2 AMIs, and `nixos-rebuild` no longer hangs when executing `systemd`.
