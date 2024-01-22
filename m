From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile-extras: 0.23.0 -> 0.24.0
Date: Mon, 22 Jan 2024 11:22:26 +0000
Message-ID: <282869.c1903797670@nixpkgs.nixlore.dev>
In-Reply-To: <282869@nixpkgs.nixlore.dev>
References: <282869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282869#issuecomment-1903797670
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error in https://github.com/NixOS/nixpkgs/issues/271610 (fixed in https://github.com/NixOS/nixpkgs/pull/271753) would also be fixed by this PR, but only in case both `qtile` and `qtile-extras` 0.24.0 would be backported to 23.11.
