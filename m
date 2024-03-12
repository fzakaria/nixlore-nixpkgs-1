From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: extremely cursed performance optimization for Hydra
Date: Tue, 12 Mar 2024 12:38:09 +0000
Message-ID: <295092.r1930800376@nixpkgs.nixlore.dev>
In-Reply-To: <295092@nixpkgs.nixlore.dev>
References: <295092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295092#pullrequestreview-1930800376
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

this looks depressingly reasonable. the squashfs images (and hence isos) do differ, but it's not clear that this change would be the immediate root cause of the difference rather than just an accident caused by pulling in a different nixpkgs state.

Reviewed-by: pennae <pennae@users.noreply.github.com>
