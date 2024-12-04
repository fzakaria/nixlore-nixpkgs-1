From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 02:37:30 +0000
Message-ID: <361573.c2516041531@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2516041531
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see the benefit in this. It would be cool to have metadata about which kernels are LTS or not. Otherwise I consider this fixing the symptom not the problem, and users will continue to have issues. Throughout the years various people have tried multiple options to solve the kernel support being removed for the latest zfs compatible version, and yet we have only a history of awkward workarounds and footguns.

I'll kindly ask again, can we mark kernels as deprecated/insecure for a short time prior to tree removal? I'll even offer to remove the kernel from the tree once we have a zfs package that can move past it.
