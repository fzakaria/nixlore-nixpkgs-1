From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeufin: don't override patch phase
Date: Fri, 17 Jul 2026 14:07:39 +0000
Message-ID: <407028.r4723391124@nixpkgs.nixlore.dev>
In-Reply-To: <407028@nixpkgs.nixlore.dev>
References: <407028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407028#pullrequestreview-4723391124
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Overriding `patchPhase` is an anti-pattern.

Is it because we'd [essentially be skipping `patches`](https://github.com/NixOS/nixpkgs/blob/dce745ce155ce35a8121ee7280e7ae53559cead3/pkgs/stdenv/generic/setup.sh#L1379-L1406) or are there other reasons?

**PS:** out of curiosity, are there other anti-patterns like this that you know of or are mentioned somewhere?

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
