From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ix: remove
Date: Fri, 11 Apr 2025 14:56:19 +0000
Message-ID: <397949.c2797152196@nixpkgs.nixlore.dev>
In-Reply-To: <397949@nixpkgs.nixlore.dev>
References: <397949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397949#issuecomment-2797152196
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it better to just drop it right now then? We have no sight on that website getting back up anytime soon, right? 

From the [docs on ryantm.github.io](https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-broken):

> If set to true, the package is marked as "broken", meaning that it won’t show up in [search.nixos.org](https://search.nixos.org/packages), and cannot be built or installed unless the environment variable [NIXPKGS_ALLOW_BROKEN](https://ryantm.github.io/nixpkgs/#opt-allowBroken) is set. Such unconditionally-broken packages should be removed from Nixpkgs eventually unless they are fixed.

Also, it's complaining because I think you have a space too much before your comment.
