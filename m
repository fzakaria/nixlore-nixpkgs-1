From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.protobuf5: 5.27.2 -> 5.28.0
Date: Sat, 31 Aug 2024 10:09:57 +0000
Message-ID: <338157.c2322850885@nixpkgs.nixlore.dev>
In-Reply-To: <338157@nixpkgs.nixlore.dev>
References: <338157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338157#issuecomment-2322850885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazel is known for being notorious distro hostile and I personally really dislike using any of my time for it.

> If we use the tarball I'm very much uncomfortable keeping sourceProvenance = [ fromSource ]

That doesn't matter as long as the tarball doesn't contain precompiled shared objects which I don't think it does.
