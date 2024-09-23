From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.k3s.{single-node,multi-node}: enable check-config for aarch64
Date: Mon, 23 Sep 2024 09:00:52 +0000
Message-ID: <343296.c2367612579@nixpkgs.nixlore.dev>
In-Reply-To: <343296@nixpkgs.nixlore.dev>
References: <343296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343296#issuecomment-2367612579
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM if ofborg is happy!

The last ofborg run there failed with:

>        error: 'k3s_1_24' has been removed from nixpkgs as it has reached end of life

@ofborg test k3s.single-node.k3s_1_28 k3s.single-node.k3s_1_29 k3s.single-node.k3s_1_30 k3s.single-node.k3s_1_31 k3s.multi-node.k3s_1_28 k3s.multi-node.k3s_1_29 k3s.multi-node.k3s_1_30 k3s.multi-node.k3s_1_31

Hopefully there's a clean way we can make trying to run all the k3s version tests at once skip those error attributes, but that seems like a separate issue from this PR!
