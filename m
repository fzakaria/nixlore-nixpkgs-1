From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Wed, 20 Mar 2024 06:40:56 +0000
Message-ID: <297218.c2008739597@nixpkgs.nixlore.dev>
In-Reply-To: <297218@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#issuecomment-2008739597
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It will make us lazy and reduce pressure to complete the migration to autoAddDriverRunpathHook.

I'm fully committed to seeing this through

> While in the midst of completing this migration, someone may come upon aliases.nix and start adding other things to it, extending the lifespan of scaffolding that ought to be temporary.

This is also necessary for out-of-tree code.

> Support for aliasing introduces complexity to cudaPackages for users and maintainers. Introducing a dependency on a new binary config flag doubles the total number configuration settings that we must support.

Agreed. But it's a necessary evil.
