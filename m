From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Wed, 18 Jun 2025 03:53:14 +0000
Message-ID: <417378.r2937645939@nixpkgs.nixlore.dev>
In-Reply-To: <417378@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#pullrequestreview-2937645939
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Uses of `pname` for `repo` should be avoided (https://github.com/NixOS/nixpkgs/issues/277994)
- Consequently unnecessary `rec` should be removed
- `fetchpatch` should be replaced by `fetchpatch2` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches)
