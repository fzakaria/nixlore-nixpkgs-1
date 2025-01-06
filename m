From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Mon, 06 Jan 2025 21:38:57 +0000
Message-ID: <371463.rc1904664281@nixpkgs.nixlore.dev>
In-Reply-To: <371463.rc1904453067@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev> <371463.rc1904453067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#discussion_r1904664281
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/pgx_ulid.nix b/nixos/tests/postgresql/pgx_ulid.nix

> (there could also be a problem with buildPgrxExtension, not sure if it supports finalAttrs, yet, which we'd need for that)

Yeah, it does not accept the argument yet. For now, I have just removed the VM tests as updating this function and its dependencies is out of scope.
