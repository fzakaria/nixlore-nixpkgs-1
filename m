From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove with lib in meta, will be dismembered later
Date: Tue, 07 Jan 2025 14:05:27 +0000
Message-ID: <371665.c2575374575@nixpkgs.nixlore.dev>
In-Reply-To: <371665@nixpkgs.nixlore.dev>
References: <371665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371665#issuecomment-2575374575
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing now misc failures that would be caught in the eval workflow.

The command I am using to test them all at once: `nix-build ci -A eval.full  --arg chunkSize 10000`
