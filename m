From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Thu, 12 Jun 2025 15:57:07 +0000
Message-ID: <407434.c2967395796@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2967395796
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I personally didn't use sops-nix/agenix and other secret management solutions yet, so I couldn't tell you.

When I wrote this build helper I looked at the code from the [npm build helper](https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/build-support/node) and used as much of that as possible.

I noticed 3 ways to pass the secrets, which I outlined in the documentation. One of them I did not implement, since it was beyond my scope.

I didn't see anything about `nix.settings-extra-sandbox-paths`. That doesn't mean it wouldn't be a good idea.

I don't plan to add any more features to this PR, since this PR seems to me like a coherent and working unit, which improves nixpkgs. 

But surely the integration of the `nix.settings-extra-sandbox-paths` can be done in a follow up PR.
