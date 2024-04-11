From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.coffea: 2024.2.2 -> 2024.4.1
Date: Thu, 11 Apr 2024 15:41:08 +0000
Message-ID: <303043.c2049990206@nixpkgs.nixlore.dev>
In-Reply-To: <303043@nixpkgs.nixlore.dev>
References: <303043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303043#issuecomment-2049990206
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, let's disable related tests in dask.

Not that easy in the end. It gets triggered during the test collection phase: https://github.com/dask/dask/blob/ba24c0aec4fc2e86bf6d6191234a47e340c835bb/dask/conftest.py#L6
