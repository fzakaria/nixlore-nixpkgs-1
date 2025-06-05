From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: 5.0.9 -> 7.0.1
Date: Thu, 05 Jun 2025 08:27:57 +0000
Message-ID: <384343.c2943235034@nixpkgs.nixlore.dev>
In-Reply-To: <384343@nixpkgs.nixlore.dev>
References: <384343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384343#issuecomment-2943235034
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up, you will need ocis_5, ocis_70, and ocis_71. That's what we [are doing](https://github.com/NixOS/nixpkgs/pull/409138) for the ocis bin version of the package, see the maintainers section of the docs I've created.

> We'll also need to implement the NixOS module changes discussed in https://github.com/NixOS/nixpkgs/pull/388222, but that can be addressed in a separate PR.

The nixos module changes are handled in my PR as well. Reviews on my PR welcome, it's been sitting awhile with no exposure :)
