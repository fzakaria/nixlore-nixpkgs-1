From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix build errors on darwin due to incorrect SDK
Date: Sat, 18 May 2024 21:09:59 +0000
Message-ID: <312711.r2064950458@nixpkgs.nixlore.dev>
In-Reply-To: <312711@nixpkgs.nixlore.dev>
References: <312711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312711#pullrequestreview-2064950458
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure why you request a review from me as I don't have a darwin machine to test on.

Diff LGTM, and going by your nixpkgs-review:

* fixes https://hydra.nixos.org/build/259373986
* fixes https://hydra.nixos.org/build/259307754
* fixes https://hydra.nixos.org/build/259274154
* fixes https://hydra.nixos.org/build/259444117

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
