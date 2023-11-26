From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.0 -> 2.2.1; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Sun, 26 Nov 2023 02:01:22 +0000
Message-ID: <269097.r1749254743@nixpkgs.nixlore.dev>
In-Reply-To: <269097@nixpkgs.nixlore.dev>
References: <269097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269097#pullrequestreview-1749254743
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

At a minimum, I think we need to bump this version to disable block cloning. Then if we want to patch, my thoughts are here: https://github.com/NixOS/nixpkgs/pull/269465#issuecomment-1826466074

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
