From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Tue, 07 Nov 2023 19:32:35 +0000
Message-ID: <266099.r1718549782@nixpkgs.nixlore.dev>
In-Reply-To: <266099@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#pullrequestreview-1718549782
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for putting this together @tmplt ! Let's split the python module out into its own derivation in `python-modules/`. That should simplify things substantially, and keeps things in line with nixpkgs convention. `passthru` can be used to help usher things like `pin.eigen3`, etc across the package boundary.
