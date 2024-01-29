From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Mon, 29 Jan 2024 17:51:05 +0000
Message-ID: <283592.c1915262515@nixpkgs.nixlore.dev>
In-Reply-To: <283592@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#issuecomment-1915262515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix run nixpkgs#angband` on a clean macOS 14.3 install inside a VM and it worked just fine. Albeit it has only curses interface, no Cocoa. 

It also built successfully after `nix-store --gc` and checking out latest master.

I guess we can close this issue?
