From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_5: pin stdenv to GCC 12
Date: Tue, 05 Dec 2023 20:15:16 +0000
Message-ID: <271954.c1841547709@nixpkgs.nixlore.dev>
In-Reply-To: <271954@nixpkgs.nixlore.dev>
References: <271954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271954#issuecomment-1841547709
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have built both of these derivations locally:

```
/nix/store/bgj8mchi88pzgs9c24xb0kivlmglfmhp-nix-2.3.17.drv
/nix/store/c076ydrflsfx4p849f810mmidpzi6yq2-nixpkgs-lib-tests.drv
```

The first derivation is the one that @ofborg choked on.  The second derivation is `eval-lib-tests` for this PR.

Therefore, I am going to merge this.

Good thing we can run CT locally!
