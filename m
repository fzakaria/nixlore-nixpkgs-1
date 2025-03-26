From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-cts: 1.3.10.0 -> 1.4.1.3
Date: Wed, 26 Mar 2025 09:26:40 +0000
Message-ID: <391105.c2753725615@nixpkgs.nixlore.dev>
In-Reply-To: <391105@nixpkgs.nixlore.dev>
References: <391105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391105#issuecomment-2753725615
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we need to remove one of the two leading `\n` here to make nixfmt happy:
https://github.com/NixOS/nixpkgs/blob/28f541ba59a96b9127ff8d7e5100a643e5aca3b4/pkgs/by-name/vu/vulkan-cts/vk-cts-sources.py#L77

Otherwise the change looks good to me (builds and passes tests `nix-build . -A vulkan-cts.tests`), thanks!
