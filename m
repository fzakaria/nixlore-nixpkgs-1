From: "StellarSt0rm" <StellarSt0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Wed, 24 Jul 2024 10:29:11 +0000
Message-ID: <317282.c2247542614@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2247542614
X-GitHub-Login: StellarSt0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... Well that's weird, i am sure my NixOS version does have that in the module, but for some reason unless i specify `hardware.uinput.enable` it wont work :/

EDIT: Yes, i am sure it has it, as the [first commit](https://github.com/NixOS/nixpkgs/commit/b6617bb59438cf35177bbd0d612971bf38ac6f67#diff-9bd6954b6c183d51a0dcbf1f540c61b89a2427e1d3ee7af1dccd98ca2c859279R147) has it, but for some reason it's not enabling
