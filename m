From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Fri, 01 Dec 2023 01:53:43 +0000
Message-ID: <271288.c1835285523@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1835285523
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @mattpolzin, I just tested your code in [the branch `test-beamPackages-mixRelease-deterministic` of `plastic-gun/nix-mix-release-unwanted-references` repo](https://github.com/plastic-gun/nix-mix-release-unwanted-references/tree/test-beamPackages-mixRelease-deterministic).

It works for all the `.beam` files built by mixRelease. This is great!

> But it does not work for Elixir itself, we should also build Elixir in the deterministic way.
