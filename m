From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11 ] rustPlatform.maturinBuildHook: specify the interpreter name
Date: Mon, 31 Mar 2025 17:03:44 +0000
Message-ID: <394748.c2766843894@nixpkgs.nixlore.dev>
In-Reply-To: <394748@nixpkgs.nixlore.dev>
References: <394748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394748#issuecomment-2766843894
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use the `-x` flag when cherry-picking. See also https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes
