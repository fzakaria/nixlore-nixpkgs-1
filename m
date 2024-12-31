From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide/nixos: remove `with lib;` part 12
Date: Tue, 31 Dec 2024 18:41:40 +0000
Message-ID: <369419.c2566653830@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419#issuecomment-2566653830
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn it! Ugh. I'm not merging any more of these because I can't verify correctness if I can't trust the tool to mutate the right areas. I checked on the commit that introduced the error (4b798ee63e85e8607a6e61ea7f755121737ac84c). It's within a "with pkgs" context and I suspect that's what caused the issue, but I can't tell.
