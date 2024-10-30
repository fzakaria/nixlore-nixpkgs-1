From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix macOS sandbox escape via builtin builders
Date: Wed, 30 Oct 2024 20:49:27 +0000
Message-ID: <352455.c2448348191@nixpkgs.nixlore.dev>
In-Reply-To: <352455@nixpkgs.nixlore.dev>
References: <352455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352455#issuecomment-2448348191
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the fallback paths need updating.

We can't update those yet without a release. We can update them after the release went through hydra. However fallback paths shouldn't be used for a normal system anyway apart from upgrades. and where this issue applies.
