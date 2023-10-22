From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pandas: 2.1.0 -> 2.1.1
Date: Sun, 22 Oct 2023 14:45:02 +0000
Message-ID: <262752.c1774113850@nixpkgs.nixlore.dev>
In-Reply-To: <262752@nixpkgs.nixlore.dev>
References: <262752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262752#issuecomment-1774113850
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm this seems to target a huge number of rebuilds... Should I target `staging` instead ?

I triggered this update because it fixes at least one python package which depends on it (`dask`).
