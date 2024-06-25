From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.dask: 2024.6.0 -> 2024.6.2
Date: Tue, 25 Jun 2024 07:10:44 +0000
Message-ID: <321175.c2188149381@nixpkgs.nixlore.dev>
In-Reply-To: <321175@nixpkgs.nixlore.dev>
References: <321175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321175#issuecomment-2188149381
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This causes `dask-expr` to fail on master.

Thanks for catching this. Fixed in #322339.
