From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Sun, 03 Mar 2024 05:53:36 +0000
Message-ID: <292667.c1975051950@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1975051950
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adminy I don't quite understand what new versions you are referring to... This PR is only for introducing support for _one of the [many] Rockchip SoCs_: the RK3588 series of SoCs in particular. This was done because I own two SBCs that use an SoC from said lineup.

Maybe you are referring to supporting boards supported by the repository you listed? In which case, I'd be a bit hesitant in adding support for those **as I do not own any of those boards**. That said, I'd be happy to maintain it, _given that someone provides me with initial feedback on what's working and what isn't_.

Edit: After having some coffee, I think you mean to tell me to do something similar to `ROCKCHIP_TPL_RK3588` but for BL31 and ROCKCHIP_TPL for the RK3568 SoC?
