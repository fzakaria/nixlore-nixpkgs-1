From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.clickclick: 1.2.2 -> 20.10.2, update upstream location
Date: Fri, 08 Nov 2024 03:50:26 +0000
Message-ID: <350156.r2422623684@nixpkgs.nixlore.dev>
In-Reply-To: <350156@nixpkgs.nixlore.dev>
References: <350156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350156#pullrequestreview-2422623684
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, seems like I made a mistake upon reviewing; it also doesn't compile for me, doing
`nix build github:tomodachi94/nixpkgs/update/python3Packages.clickclick/20.10.2#python3Packages.clickclick`
(I guess I just somehow pulled the old library? I think I mistyped the PR number ... embarrasing :face_exhaling:)

Adding `six` and `flake8` back to `propagatedBuildInputs` does seem to make it build though; can you check @khaneliman?
