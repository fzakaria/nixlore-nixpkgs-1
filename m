From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chicago95: init at 3.0.1
Date: Sun, 09 Nov 2025 09:52:51 +0000
Message-ID: <335968.c3507857939@nixpkgs.nixlore.dev>
In-Reply-To: <335968@nixpkgs.nixlore.dev>
References: <335968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335968#issuecomment-3507857939
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i was looking at this due to #459759. The "Broken since the last 64 hydra evals" obviously seems to be a false positive. But it does seem like this package currently doesn't build:

https://hydra.nixos.org/build/312418360

https://hydra.nixos.org/build/312418360/nixlog/1

I was also able to reproduce the failure mode on master with a nix-build locally as well.

So this does seem to be something which needs a follow up.
