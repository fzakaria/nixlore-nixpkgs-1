From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 16:17:43 +0000
Message-ID: <345940.r2346040551@nixpkgs.nixlore.dev>
In-Reply-To: <345940@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#pullrequestreview-2346040551
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I did not know that exists. I more or less upstreamed the module I've been using in the past year

I must say, I'm not too happy about a different module being added to nixpkgs now.

The stuff in `authentik-nix` got testing by quite a bunch of people and has more (already tested) features already such as

* support for LDAP & RADIUS outpost
* units configured to work with media uploads
* a wrapper for the `ak` script (useful for a few maintenance tasks)
* A more extensive VM test verifying the entire setup process.

I fail to understand why we're trying to get an implementation in with less features when there's a community-tested version ready with more features integrated. I think it would be way better to add the entire module from there into nixpkgs or re-use the parts from it here (with credit to the original authors ideally).
