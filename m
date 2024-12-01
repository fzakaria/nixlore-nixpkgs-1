From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.tensorflow: use tensorflow-bin by default
Date: Sun, 01 Dec 2024 00:25:40 +0000
Message-ID: <345658.c2509492120@nixpkgs.nixlore.dev>
In-Reply-To: <345658@nixpkgs.nixlore.dev>
References: <345658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345658#issuecomment-2509492120
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just hoping this won't lead to dependencies important to the subsequent TF source builds being removed from `nixpkgs`, making it even harder to proceed with the source build PRs. I'm currently happy to be able to build different versions in the 2.13-2.17 range, which helps fixing remaining bugs as it's possible to bisect on the `tensorflow` commit history and check against `nixpkgs` if necessary.

Thanks once again for investing your time on this @zeuner !
We all agree that having a well functioning source-based derivation for `tensorflow` would be ideal.
Please, do not hesitate to ping me whenever you want a review or some testing of your PRs.

Using the binary download was the best short-term solution available to avoid having too many packages broken.
