From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Wed, 02 Apr 2025 08:17:20 +0000
Message-ID: <393724.c2771765862@nixpkgs.nixlore.dev>
In-Reply-To: <393724@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2771765862
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for testing! At least the `rtree_read.constprop.0` difference appears to have gone away.

Could you share the `nix log /nix/store/rln3igh7b9f3mfz1rk62ff6i6lpy57fg-jemalloc-5.3.0` from the third machine?

(one remaining somewhat-suspicious option is `-g3`, but that's shooting in the dark at this point...)
