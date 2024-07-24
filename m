From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: opening file '/nix/store/....': No such file or directory` on nix store commands
Date: Wed, 24 Jul 2024 16:16:12 +0000
Message-ID: <329604.c2248420007@nixpkgs.nixlore.dev>
In-Reply-To: <329604@nixpkgs.nixlore.dev>
References: <329604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329604#issuecomment-2248420007
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not related to nixpkgs, it's a nix thing. And if you're getting these errors you need to do a store repair, you probably have some disk corruption.
