From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stage-2-init: fix false positives for RO Nix store mounts
Date: Mon, 20 Jan 2025 08:44:37 +0000
Message-ID: <375257.c2601770741@nixpkgs.nixlore.dev>
In-Reply-To: <375257@nixpkgs.nixlore.dev>
References: <375257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375257#issuecomment-2601770741
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One edgecase I considered is that if the store is under a readonly mount (as opposed to one itself) we will still perform the RO bind mount, but I'm not sure this is actually worth changing.
