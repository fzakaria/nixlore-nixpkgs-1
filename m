From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Wed, 05 Feb 2025 16:00:41 +0000
Message-ID: <377439.rc1943236351@nixpkgs.nixlore.dev>
In-Reply-To: <377439.patch.1ca176427921@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.patch.1ca176427921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1943236351
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rocq/default.nix b/pkgs/build-support/rocq/default.nix

Shouldn't we keep a single directory in build-support (either `coq` for now, or `rocq-prover`)?
