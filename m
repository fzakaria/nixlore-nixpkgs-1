From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Thu, 18 Jan 2024 16:32:18 +0000
Message-ID: <271586.c1898821036@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1898821036
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt , I found [this commit](https://github.com/NixOS/nixpkgs/commit/ee7f05659540612cdcdbf3dc88219ea48df960e3) merged as a part of this PR updating python3Packages.rasterio to version 4 which [doesn't exist](https://github.com/rasterio/rasterio/releases). Package with this change doesn't even build ! It looks very suspicious to me !

This should have only been included if they didn't mark that tag as a `pre-release`. Looks like it was already reverted but the forced update of all packages will sometimes get these errors propagating to us.
