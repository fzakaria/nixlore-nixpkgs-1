From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.awkward: 2.6.3 -> 2.6.4
Date: Mon, 06 May 2024 10:26:52 +0000
Message-ID: <309489.c2095658379@nixpkgs.nixlore.dev>
In-Reply-To: <309489@nixpkgs.nixlore.dev>
References: <309489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309489#issuecomment-2095658379
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dask-awkward` failures on darwin are already present on `master`, so it is not a regression.
(`coffea` fails because it depends on `dask-awkward`.
