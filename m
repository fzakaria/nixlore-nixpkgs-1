From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Wed, 13 Nov 2024 17:10:40 +0000
Message-ID: <353513.c2474241406@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#issuecomment-2474241406
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like: `cd doc; nix-build; firefox --new-tab file://$(pwd)/result/index.html#my-anchor` and observe that it redirects

For server-side redirects (once we have them) you'd need to run `netlify-cli` like we do on nix.dev: https://github.com/NixOS/nix.dev/blob/master/CONTRIBUTING.md#local-preview. Or we could generate an nginx config and run a service; or a VM; it's Nix, we can do *anything* :rofl:!
