From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosMinimal: init - nixos with minimal modules
Date: Fri, 09 May 2025 13:36:42 +0000
Message-ID: <401751.r2828375144@nixpkgs.nixlore.dev>
In-Reply-To: <401751@nixpkgs.nixlore.dev>
References: <401751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401751#pullrequestreview-2828375144
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should be done with less new stuff by leveraging the existing minimal entrypoint.

It'd be good to have a separation between the entrypoint and the module set (profile), so that we don't end up maintaining a ton of subtly distinct entrypoints. We already have too many.
