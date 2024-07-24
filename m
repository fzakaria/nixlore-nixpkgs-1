From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/deprecated: alias mapAttrsFlatten to mapAttrsToList
Date: Wed, 24 Jul 2024 10:10:29 +0000
Message-ID: <328381.c2247488340@nixpkgs.nixlore.dev>
In-Reply-To: <328381@nixpkgs.nixlore.dev>
References: <328381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328381#issuecomment-2247488340
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no we really just need an unconditional `lib.warn` here. The `isInOldestRelease` thing is a bit confusing, but it's not needed here, see also https://github.com/NixOS/nixpkgs/issues/291939
