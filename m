From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: patch 'main.c' to fix build for 6.10-kernel, 0.38.0 -> 0.38.1
Date: Tue, 23 Jul 2024 15:57:20 +0000
Message-ID: <329418.c2245632545@nixpkgs.nixlore.dev>
In-Reply-To: <329418@nixpkgs.nixlore.dev>
References: <329418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329418#issuecomment-2245632545
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgs/by-name` check failure was [a problem on master](https://github.com/NixOS/nixpkgs/pull/329436), a rebase should fix it :)
