From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma,prisma-engines: 6.0.1 -> 6.3.0
Date: Sat, 01 Feb 2025 11:19:04 +0000
Message-ID: <376285.c2628910946@nixpkgs.nixlore.dev>
In-Reply-To: <376285@nixpkgs.nixlore.dev>
References: <376285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376285#issuecomment-2628910946
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to the update, but needs to be fixed soon-ish: there are a lot of broken symlinks installed in `$out`. ([full list](https://paste.fliegendewurst.eu/Vjn2Oc.log#L943))
`ERROR: noBrokenSymlinks: the symlink /nix/store/7ly5f9wmnrllyj9p8l3s2a985qb1kch4-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/@types/node points to a missing target /nix/store/7ly5f9wmnrllyj9p8l3s2a985qb1kch4-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+node@18.19.31/node_modules/@types/node`

Meaning the package will break once #370750 reaches master.
