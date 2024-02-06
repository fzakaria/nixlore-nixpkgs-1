From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: implement a way to override a property based on its previous value
Date: Tue, 06 Feb 2024 22:32:59 +0000
Message-ID: <286578.c1930882245@nixpkgs.nixlore.dev>
In-Reply-To: <286578@nixpkgs.nixlore.dev>
References: <286578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286578#issuecomment-1930882245
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I don't understand what's more complicated about it than override already is.

By making the overriding feature more capable and complex, we remove an incentive to write good declarative modules that properly support the use cases that might also be achievable with `mkForceWith` (or `mkPostMerge` or whatever).
Users will be worse off, for being required to program rather than treat `configuration.nix` as a configuration file. Configuration UIs can not feasibly support it either.
