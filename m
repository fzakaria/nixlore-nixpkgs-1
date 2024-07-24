From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/deprecated: alias mapAttrsFlatten to mapAttrsToList
Date: Wed, 24 Jul 2024 09:13:30 +0000
Message-ID: <328381.r2196089067@nixpkgs.nixlore.dev>
In-Reply-To: <328381@nixpkgs.nixlore.dev>
References: <328381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328381#pullrequestreview-2196089067
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a `lib.warn` would be best! (We'd only need a `lib.warnIf (isInOldestRelease 2411)` if the replacement were introduced in the same change)
