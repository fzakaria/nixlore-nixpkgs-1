From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: add update.nix
Date: Sun, 24 Nov 2024 09:28:57 +0000
Message-ID: <358335.c2495889192@nixpkgs.nixlore.dev>
In-Reply-To: <358335@nixpkgs.nixlore.dev>
References: <358335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358335#issuecomment-2495889192
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-update` uses `replace()` to replace all matched versions directly. Solving this problem with logic will significantly increase the complexity. Therefore, this PR will continue after `nix-update` fixes this problem.

https://github.com/Mic92/nix-update/pull/296
