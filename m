From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Wed, 18 Jun 2025 17:48:17 +0000
Message-ID: <417630.c2985192581@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-2985192581
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I submitted a PR to upstream so that `versionCheckHook` will work and to make building from source possible (e.g. dependency resolution doesn't work yet with a mitmcache) [structurizr/cli#175](https://github.com/structurizr/cli/pull/175)

Ah, you were already working on this?

I was at some point also thinking of seeing how to build it from source, such I would have a nix flake as part of the structurizr-cli repo -- but I didn't think I'd know enough about java nor nix, never mind the combination of these two.

Would you rather wait for your PR to be merged in and then be able to build from source instead?
