From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Thu, 25 Apr 2024 15:18:55 +0000
Message-ID: <298388.r2022873756@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#pullrequestreview-2022873756
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I used `git range-diff master 062f308b9601f3fec588c8df0225eff7731f9834 32b9f37d57826364db0bc579ee75fa82af1fd623` to verify the contents of that last force-push and it looks good.

I would prefer if we had more info about what targets are missing in that list and why.
Maybe we should have a comment above that `gpuTarget` simply stating that
these are the defaults with `gfx940` and `gfx941` removed because they are early engineering samples and `gfx1012` removed, because of the patch that makes it unused.

Otherwise it will be difficult to get this list right on future ROCm updates.

Reviewed-by: mschwaig <mschwaig@users.noreply.github.com>
