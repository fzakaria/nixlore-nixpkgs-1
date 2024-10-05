From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nvidia-ml-py: 12.555.43 -> 12.560.30
Date: Sat, 05 Oct 2024 22:16:14 +0000
Message-ID: <346660.c2395212120@nixpkgs.nixlore.dev>
In-Reply-To: <346660@nixpkgs.nixlore.dev>
References: <346660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346660#issuecomment-2395212120
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird. python312Packages.circus @0.18.0 downloads from Hydra. Also works for 3.11. I don't see any dependencies that would trigger a rebuild based on your PR.

Actually, I forced the rebuild of `circus` on the `master` branch and I face the same error (i.e. tests hanging and failing).
So, it's currently not buildable from the darwin builders...
