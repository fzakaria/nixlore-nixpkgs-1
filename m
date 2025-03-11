From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: fix race condition in test suite
Date: Tue, 11 Mar 2025 13:44:24 +0000
Message-ID: <388542.c2714350954@nixpkgs.nixlore.dev>
In-Reply-To: <388542@nixpkgs.nixlore.dev>
References: <388542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388542#issuecomment-2714350954
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @phaer Do you expect they will 1) review 2) merge and 3) release the patch very quickly that it's worth holding off this update? I'd prefer not to have this broken. (I also would like to add podman dependency to podman-desktop earlier; and I can't without this fixed.)

Probably quick enough, yes. It already has got a review. And I generally think it's a good habit to wait for upstreams feedback before adding patches. (Unless it's urgent security-wise ofc).

How would you be blocked by this? You can still apply this PR locally or in a fork and prepare other PRs, etc. no? And even if we merge immediately, it would probably need a few days until it ends up in nixpkgs-unstable.
