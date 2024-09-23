From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.k3s.{single-node,multi-node}: enable check-config for aarch64
Date: Mon, 23 Sep 2024 14:27:34 +0000
Message-ID: <343296.c2368453838@nixpkgs.nixlore.dev>
In-Reply-To: <343296@nixpkgs.nixlore.dev>
References: <343296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343296#issuecomment-2368453838
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like for aarch64 linux we got passes for most of them, and then that "services have not yet been read at least once" error for multi-node.k3s_1_29 and multi-node.k3s_1_28.

I don't think that's related to this PR.
Looks good to me!
