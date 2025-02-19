From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: init at 1.273.0
Date: Wed, 19 Feb 2025 13:11:53 +0000
Message-ID: <381276.c2668616094@nixpkgs.nixlore.dev>
In-Reply-To: <381276@nixpkgs.nixlore.dev>
References: <381276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381276#issuecomment-2668616094
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a thought. It might be worth asking the maintainer of [nix-update](https://github.com/Mic92/nix-update) if they would accept a PR to add this functionality to `nix-update`. The script is all boilerplate. The version number and url are in the main recipe, and the tarball can be stripped from the end. Then you would be able to just do the `passthru.updateScript = nix-update-script {} ;` semantics for all the tar'd node packages.

Aside from that, really nice work. Thank you.
