From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo-control: fix build
Date: Mon, 26 Feb 2024 01:32:21 +0000
Message-ID: <291460.r1899830842@nixpkgs.nixlore.dev>
In-Reply-To: <291460@nixpkgs.nixlore.dev>
References: <291460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291460#pullrequestreview-1899830842
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving, as overall this is a net improvement and doesn't cause additional issues (at least from what I see from `diffoscope`).

Side note: I believe the `python3.pkgs` in the original would cause issues with splicing (as opposed to `python3Packages`).

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
