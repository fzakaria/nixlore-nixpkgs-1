From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Thu, 12 Dec 2024 11:18:50 +0000
Message-ID: <359145.c2538601238@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2538601238
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following @YorikSar's instructions to the letter, I get of course a different commit (9635ba269b2542cbaa6c32ad42f21a4dc9d0b667) because of the recent changes, but I also get the dreaded hash mismatch:

```
'/nix/store/hz5d3vrkz7sl33hig07df9y4axk6crbk-topiary-0.5.1-vendor-staging.drv':
         specified: sha256-o3Y37W6d2kVI6zsyrOZ8UJXehhDVeFYE+BZPiMq3ArY=
            got:    sha256-bk5993v0wn/emzJKvxaPBYjqCmP0BpOuFMga7ZOyqXg=
error: 1 dependencies of derivation '/nix/store/h4ljrg6nmzccj3n11p8w1fnkr1l61mb9-topiary-0.5.1-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hvgvqmr6qnhfwiq8y5x14hnd1c1idq7n-topiary-0.5.1.drv' failed to build
```
