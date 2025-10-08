From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: use nix coredns package by default
Date: Wed, 08 Oct 2025 08:21:51 +0000
Message-ID: <424296.c3380307073@nixpkgs.nixlore.dev>
In-Reply-To: <424296@nixpkgs.nixlore.dev>
References: <424296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424296#issuecomment-3380307073
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, if this is not merged, the passthru.tests of coredns should be removed. They signal false security for the coredns package atm.
