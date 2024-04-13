From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.Rhisat2: fix build
Date: Sat, 13 Apr 2024 19:44:59 +0000
Message-ID: <302192.c2053741772@nixpkgs.nixlore.dev>
In-Reply-To: <302192@nixpkgs.nixlore.dev>
References: <302192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302192#issuecomment-2053741772
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it'd be better to backport the patch, you're essentially recreating it in your nix expression.

ok, here it is:

https://github.com/b-rodrigues/nixpkgs/commit/3c4e1f8000b2e88c532097eb16054a21fbe0b415

I don't know how to add this to this PR, I think the easiest is for @Kupac to simply add it?
