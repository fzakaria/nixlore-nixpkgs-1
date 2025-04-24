From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.pygame{,-ce}: unbreak on darwin
Date: Thu, 24 Apr 2025 00:43:14 +0000
Message-ID: <401206.c2825861869@nixpkgs.nixlore.dev>
In-Reply-To: <401206@nixpkgs.nixlore.dev>
References: <401206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401206#issuecomment-2825861869
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`easyabs`'s failure is unrelated.
It is caused by `python3Packages.cx-freeze` failing to build. Fixed in https://github.com/NixOS/nixpkgs/pull/401270.
