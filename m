From: "deviantsemicolon" <deviantsemicolon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linux-tkg
Date: Wed, 18 Dec 2024 06:19:02 +0000
Message-ID: <287189.c2550450540@nixpkgs.nixlore.dev>
In-Reply-To: <287189@nixpkgs.nixlore.dev>
References: <287189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287189#issuecomment-2550450540
X-GitHub-Login: deviantsemicolon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out, Nix has builtin tools to patch the kernel. There's a module called boot.kernelPatches. Using the fetchPatch fetcher combined with this module, you can just get the linux-tkg patches directly from the git repo. No module making required. Just make sure you update the patch hashes before updating the kernel so you don't break it. 

This information is split between three different sections across two different Nix manuals, so you aren't able to find it easily. But apparently, it exists. Hope this helps :)
