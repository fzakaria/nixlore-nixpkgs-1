From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_xen: sync with xen meta attributes
Date: Sun, 25 Aug 2024 17:39:54 +0000
Message-ID: <337253.c2308936457@nixpkgs.nixlore.dev>
In-Reply-To: <337253@nixpkgs.nixlore.dev>
References: <337253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337253#issuecomment-2308936457
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we need to keep EOL versions of Xen in nixpkgs? 

We keep outdated versions in `knownVulnerabilitites` for one release cycle before deleting them. This prevents users from suddenly updating to a non-existent Xen version.

> Perhaps, this will show the intention better?

This looks good, and I was trying to do something similar with a `let` statement in the `meta` set.
