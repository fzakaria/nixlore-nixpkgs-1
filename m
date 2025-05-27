From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Tue, 27 May 2025 08:23:51 +0000
Message-ID: <402019.c2911627477@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#issuecomment-2911627477
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added CI integration in the repo itself to show how to build it and to check it behaves correctly as there it will have access to all the HIL infrastructure so the output can then be used to interact directly with the HW.

The only issue I see is atm I use this branch since it's "stable" but I'd like to keep the CI there (maybe expand it to other platforms) and use directly the commit from the repo to take into account the changes.

Would you know how to implement that? Like define `flake.nix` or `default.nix` in the repo itself? It would go along with the developer perspective to build the changes locally.

https://github.com/luxonis/depthai-core/pull/1337
