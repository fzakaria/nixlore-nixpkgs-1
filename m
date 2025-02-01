From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.branca: disable failing tests, python313Packages.folium: disable failing tests
Date: Sat, 01 Feb 2025 19:42:32 +0000
Message-ID: <378527.c2629085504@nixpkgs.nixlore.dev>
In-Reply-To: <378527@nixpkgs.nixlore.dev>
References: <378527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378527#issuecomment-2629085504
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...was there a reason to open this?

To fix the failures mentioned by `nix-review` in https://github.com/NixOS/nixpkgs/pull/377673. I removed the azure-kusto-* updates from this PR as after merged #377673 should be good to go.
