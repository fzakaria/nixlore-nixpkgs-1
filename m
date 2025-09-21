From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-{rebuild; install}: rework logic; use `system.nix`
Date: Sun, 21 Sep 2025 20:14:05 +0000
Message-ID: <389487.c3316237392@nixpkgs.nixlore.dev>
In-Reply-To: <389487@nixpkgs.nixlore.dev>
References: <389487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389487#issuecomment-3316237392
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I didn't know about this. Thanks.

To be fair I don't think I openly announced this. What generally happens is that most PRs affecting `nixos-rebuild` I end up being pinged up and then I push people to port it to `nixos-rebuild-ng` if needed. This probably only happened once or twice too since nobody seems to be pushing new features to `nixos-rebuild` anyway.
