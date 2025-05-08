From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Thu, 08 May 2025 07:48:33 +0000
Message-ID: <394797.c2862101880@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2862101880
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, [what lovely timing](https://github.com/NixOS/nixpkgs/pull/405153). lol.

> What's the state here, will this be kept or reverted?

See #402991, the change is effectively unnoticeable now, as `meta.maintainers` now contains `meta.teams` entries.
