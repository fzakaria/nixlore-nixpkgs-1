From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linuxPackages.nvidiaPackages.production 535.129.03 -> 535.154.05
Date: Fri, 16 Feb 2024 16:43:09 +0000
Message-ID: <289292.c1948856135@nixpkgs.nixlore.dev>
In-Reply-To: <289292@nixpkgs.nixlore.dev>
References: <289292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289292#issuecomment-1948856135
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that nvidia drivers tend to explode if you combine them, so if we backport updates it will break running installations.

Until we have a way to do updates without mixing runtime versions I personally remain hesitant about backporting to stable.
