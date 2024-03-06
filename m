From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.1 -> 4.1.2
Date: Wed, 06 Mar 2024 22:33:10 +0000
Message-ID: <293787.c1981966112@nixpkgs.nixlore.dev>
In-Reply-To: <293787@nixpkgs.nixlore.dev>
References: <293787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293787#issuecomment-1981966112
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we mark it as broken for that arch?

The breakage seems to be related to `vmTools`, which is only used to build images for `passthru.tests`.

The breakage of a `passthru.tests` test case doesn't sound sufficient to mark a package as broken.
