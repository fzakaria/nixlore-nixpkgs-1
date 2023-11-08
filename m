From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/luks: Allow for many key files
Date: Wed, 08 Nov 2023 02:18:06 +0000
Message-ID: <266169.r1719195676@nixpkgs.nixlore.dev>
In-Reply-To: <266169@nixpkgs.nixlore.dev>
References: <266169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266169#pullrequestreview-1719195676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to add a mkRenamedModule, so people with existing `keyFile` options can just transition to a `keys.<fileName>` without getting a hard eval failure.
