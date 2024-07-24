From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/deprecated: alias mapAttrsFlatten to mapAttrsToList
Date: Wed, 24 Jul 2024 10:14:20 +0000
Message-ID: <328381.c2247504552@nixpkgs.nixlore.dev>
In-Reply-To: <328381@nixpkgs.nixlore.dev>
References: <328381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328381#issuecomment-2247504552
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically `isInOldestRelease` is asking "is the new feature that replaces the old one in the oldest supported release?", which is always `true` if the replacement already exists in all supported releases
