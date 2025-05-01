From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reth: init at 1.3.12
Date: Thu, 01 May 2025 03:29:19 +0000
Message-ID: <284172.c2844000397@nixpkgs.nixlore.dev>
In-Reply-To: <284172@nixpkgs.nixlore.dev>
References: <284172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284172#issuecomment-2844000397
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @FliegendeWurst !

I've addressed each of your comments.

I've also updated the PR to intialise at the (now stable) version 1.3.12.

I've removed the `Cargo.lock` in favour of using `cargoHash` which uses less space and is friendlier with the `nix-update-script` behaviour.
