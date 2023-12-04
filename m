From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.azure-identity: fix propogatedBuildImports and darwin
Date: Mon, 04 Dec 2023 17:26:27 +0000
Message-ID: <272020.c1839127170@nixpkgs.nixlore.dev>
In-Reply-To: <272020@nixpkgs.nixlore.dev>
References: <272020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272020#issuecomment-1839127170
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

looks like `release-23.11` is still at 1.14.0 so will skip the backport.
