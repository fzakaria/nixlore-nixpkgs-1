From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.statsd broken
Date: Sun, 22 Oct 2023 05:31:08 +0000
Message-ID: <262289.c1774000151@nixpkgs.nixlore.dev>
In-Reply-To: <262289@nixpkgs.nixlore.dev>
References: <262289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262289#issuecomment-1774000151
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This rabbithole goes deeper than just the user uid. `statsd` doesn't even exist in nixpkgs anymore.

#### History:
- Issue detailing that statsd is broken and unmaintained: #46118
- PR, removing everything except the nixos module, only disabling it: #50361
- PR, accidentally reintroducing the (now broken) module: #207138

These days, the project seems kinda maintained? No active development, but there are quite a few recent commits: https://github.com/statsd/statsd/commits/master. Not sure if it's a good idea to reintroduce it, or to just remove the module.
