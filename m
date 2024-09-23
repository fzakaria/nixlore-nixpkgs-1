From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.k3s.{single-node,multi-node}: enable check-config for aarch64
Date: Mon, 23 Sep 2024 12:36:18 +0000
Message-ID: <343296.c2368089822@nixpkgs.nixlore.dev>
In-Reply-To: <343296@nixpkgs.nixlore.dev>
References: <343296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343296#issuecomment-2368089822
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.. Okay, learned my lesson, I'll run em all as separate commands instead of one long command and make sure that passes. That one looked happy though, so I'm optimistic!

@ofborg test k3s.single-node.k3s_1_29
@ofborg test k3s.single-node.k3s_1_30
@ofborg test k3s.single-node.k3s_1_31
@ofborg test k3s.multi-node.k3s_1_28
@ofborg test k3s.multi-node.k3s_1_29
@ofborg test k3s.multi-node.k3s_1_30
@ofborg test k3s.multi-node.k3s_1_31
