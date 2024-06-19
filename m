From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` hangs when building/switching system
Date: Wed, 19 Jun 2024 18:59:54 +0000
Message-ID: <319440.c2179323015@nixpkgs.nixlore.dev>
In-Reply-To: <319440@nixpkgs.nixlore.dev>
References: <319440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319440#issuecomment-2179323015
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eventually I just tried sudo systemctl stop nixos-rebuild-switch-to-configuration.service and the nixos-rebuild switch immediately succeeded. ¯\_(ツ)_/¯

Yeah, that happened in my experience too. Only, it didn't fix anything long term for me. Maybe it was just corrupted in secondary memory, but not in your store?
