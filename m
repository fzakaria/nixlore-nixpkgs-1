From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suwayomi-server: 1.1.1 -> 2.1.1867
Date: Sun, 04 May 2025 16:44:26 +0000
Message-ID: <400589.rc2072660180@nixpkgs.nixlore.dev>
In-Reply-To: <400589.patch.410aac158bdd@nixpkgs.nixlore.dev>
References: <400589@nixpkgs.nixlore.dev> <400589.patch.410aac158bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400589#discussion_r2072660180
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/suwayomi-server.nix b/nixos/tests/suwayomi-server.nix

If you have the time, might as well migrate `handleTest` to `runTest` in `all-tests.nix`. Should be a rather trivial change, but feel free to just resolve this comment if you just want the update to go through for now

See https://github.com/NixOS/nixpkgs/issues/386873
