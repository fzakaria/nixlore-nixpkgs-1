From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s_1_31: 1.31.1+k3s1 -> 1.31.2+k3s1
Date: Wed, 06 Nov 2024 10:45:23 +0000
Message-ID: <352182.c2459410267@nixpkgs.nixlore.dev>
In-Reply-To: <352182@nixpkgs.nixlore.dev>
References: <352182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352182#issuecomment-2459410267
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix build .#k3s.passthru.tests.multi-node fails in aarch64-linux

I can't reproduce the failing test on aarch64. The multi-node test seems to be very flaky (it succeeded for me only after 2 restarts), but when it failed I got an error like `services have not yet been read at least once, cannot construct envvars`, not `INVALIDARGUMENT` or anything related to flags. The ofborg tests also have succeeded on aarch64, are you sure that the error you get is related to the update?
