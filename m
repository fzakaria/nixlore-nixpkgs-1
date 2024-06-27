From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: fix using etc overlay on cross-compiled systems
Date: Thu, 27 Jun 2024 02:51:16 +0000
Message-ID: <305694.c2193062969@nixpkgs.nixlore.dev>
In-Reply-To: <305694@nixpkgs.nixlore.dev>
References: <305694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305694#issuecomment-2193062969
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I rebased my changes on top of your recent commits, but I think we also need to fix the package set where `composefs` and `erofs-utils` come from
