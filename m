From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Sun, 07 Jan 2024 20:09:37 +0000
Message-ID: <278498.r1807864244@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#pullrequestreview-1807864244
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 278498` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bytecode-viewer

It builds & works now, but the non-determinism will still require a patch. This problem is being tracked treewide in https://github.com/NixOS/nixpkgs/issues/278518 and fixes need to be submitted on a per-package basis, so we shouldn't introduce more of it if possible.

Can both of you take a look at the links from earlier & the linked issue, and try to address this for your package? Then I think this would be good to merge.
