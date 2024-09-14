From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sentence-transformers: 2.7.0 -> 3.1.0
Date: Sat, 14 Sep 2024 17:56:48 +0000
Message-ID: <341872.r2304937406@nixpkgs.nixlore.dev>
In-Reply-To: <341872@nixpkgs.nixlore.dev>
References: <341872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341872#pullrequestreview-2304937406
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like `torchvision` is not a dependency: https://github.com/UKPLab/sentence-transformers/blob/v3.1.0/pyproject.toml#L32-L41.
