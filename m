From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication"
Date: Fri, 14 Mar 2025 21:10:40 +0000
Message-ID: <389939.c2725784812@nixpkgs.nixlore.dev>
In-Reply-To: <389939@nixpkgs.nixlore.dev>
References: <389939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389939#issuecomment-2725784812
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will attempt to do this again with checks to exclude all packages which do not depend on the electron package.
