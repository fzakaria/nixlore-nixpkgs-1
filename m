From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quirc: drop SDL dependency
Date: Wed, 12 Mar 2025 01:22:37 +0000
Message-ID: <389124.c2716132495@nixpkgs.nixlore.dev>
In-Reply-To: <389124@nixpkgs.nixlore.dev>
References: <389124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389124#issuecomment-2716132495
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can’t we just use `makeFlags` rather than patching the source?

good call, i keep forgetting how cursed `make` is in just letting you override stuff by command line flags. This does indeed seem to work.
