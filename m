From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OVMF: add `passthru.mergedFirmware` parameter; xen: use the merged OVMF blob
Date: Thu, 23 Jan 2025 18:07:32 +0000
Message-ID: <373560.c2610607689@nixpkgs.nixlore.dev>
In-Reply-To: <373560@nixpkgs.nixlore.dev>
References: <373560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373560#issuecomment-2610607689
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's against by-name rules (and the CI checks) to reference across packages in by-name. You could probably move the builder to `by-name/bu/buildXenPackage/package.nix` for auto loading though.
