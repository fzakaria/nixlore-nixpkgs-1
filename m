From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vigra: enable tests
Date: Sun, 26 Jan 2025 14:31:09 +0000
Message-ID: <375853.r2574298844@nixpkgs.nixlore.dev>
In-Reply-To: <375853@nixpkgs.nixlore.dev>
References: <375853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375853#pullrequestreview-2574298844
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code looks fine to me. The build time doesn't seem too bad. I've seen plenty of packages that takes a lot longer (ifcopenshell build itself is far longer, gdal tests are far longer too etc), so I'd vote to include the tests. I don't know if there is a global policy to choose between the 2 though.

Reviewed-by: autra <autra@users.noreply.github.com>
