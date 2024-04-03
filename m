From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.91.0 -> 0.92.0
Date: Wed, 03 Apr 2024 13:58:26 +0000
Message-ID: <295665.c2034698408@nixpkgs.nixlore.dev>
In-Reply-To: <295665@nixpkgs.nixlore.dev>
References: <295665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295665#issuecomment-2034698408
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the plugin packages will also need updates too, especially with the breaking plugin interface changes, right? #293614 for previous diff example

Just pushed a commit updating them. It's my first contribution to nixpkgs and I'm confused about how to proceed with packages that have `nix-update-script`. I guess manually updating them won't hurt 🤔
