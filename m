From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Sun, 02 Mar 2025 16:01:19 +0000
Message-ID: <386368.c2692794442@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2692794442
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems Codeowners v2 is failing because @phip1611 and i aren't in the NixOS organization/don't have write access to nixpkgs. How does one fix that?

phip1611 is not in the NixOS organization because they either rejected or missed the invite. They can request an invite in https://matrix.to/#/#org_owners:nixos.org afaik. You'll be invited to the NixOS organization when you're the maintainer of a package (or option probs) so we might need to add you to OWNERS in a follow-up PR - that's just my guess, a committer will know better.
