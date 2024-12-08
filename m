From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.13-2024.11.12 -> 3.2.15-2024.12.10
Date: Sun, 08 Dec 2024 14:03:11 +0000
Message-ID: <362758.r2486994575@nixpkgs.nixlore.dev>
In-Reply-To: <362758@nixpkgs.nixlore.dev>
References: <362758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362758#pullrequestreview-2486994575
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you replace all `--replace` by `--replace-fail` in `installPhase` please ?
