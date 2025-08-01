From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kernel: cannot control the modules load order
Date: Fri, 01 Aug 2025 19:41:25 +0000
Message-ID: <420419.c3145590653@nixpkgs.nixlore.dev>
In-Reply-To: <420419@nixpkgs.nixlore.dev>
References: <420419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420419#issuecomment-3145590653
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco my system doesn't boot anymore since the kernel module order is alphabetical now, I don't know why it's order sensitive on my system. I think lists are arguably the better choice here since they can be manipulated with priorities to change the order if you have to. I reverted 98652f9a901aac50c1d7780ea3507439803a3408 and my system booted again (there are more commits to the blacklist and such too).
