From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 13.17.0 -> 14.5.0
Date: Thu, 10 Jul 2025 18:10:48 +0000
Message-ID: <376396.c3058441546@nixpkgs.nixlore.dev>
In-Reply-To: <376396@nixpkgs.nixlore.dev>
References: <376396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376396#issuecomment-3058441546
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cypress is now at 14.5.1.
> 
> Also, how do we get CI to run on all systems, so it will update all four sha256s?

For @r-ryantm PR's, it's done through https://github.com/nix-community/nixpkgs-update but I'm not quite sure how to have it done automatically.

This PR can be closed since #422736 was merged, I didn't even know it was here when I opened the other one.
