From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 28 Oct 2025 20:45:25 +0000
Message-ID: <420575.c3458411765@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-3458411765
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performance impact (Nix 2.30.1):
----
| Derivation | Thunks Before PR | Thunks After PR | % Change |
|--|--|--|--|
| legacyPackages.x86_64-linux.linuxPackages_latest.kernel | 1259730 | 1293049 | 2.64 |
iso_graphical |  117783731 | 121095124 | 2.81 |
-----
