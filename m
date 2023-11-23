From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add -H:PageSize=64K build option on aarch64
Date: Thu, 23 Nov 2023 19:33:27 +0000
Message-ID: <268774.c1824847621@nixpkgs.nixlore.dev>
In-Reply-To: <268774@nixpkgs.nixlore.dev>
References: <268774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268774#issuecomment-1824847621
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Throwing my comment into the ring: I think having an explicit `PageSize` value set in a `buildGraalvmNativeImage` would be a good move, instead of relying on the default behavior of `PageSize=0`.
