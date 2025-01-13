From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: improve readability of meta using "with lib;"
Date: Mon, 13 Jan 2025 21:12:48 +0000
Message-ID: <373548.c2588223578@nixpkgs.nixlore.dev>
In-Reply-To: <373548@nixpkgs.nixlore.dev>
References: <373548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373548#issuecomment-2588223578
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'm surprised with this PR, we (the maintainers) are trying to get rid of `with lib;` in every PR we review, especially when they are in front of an attribute set.

It may improve readability (and I'm not sure of that, this is opinionated), but it may mess with any kind of static analysis tools the Nix language might have.

So, I don't agree with this PR, at all.
