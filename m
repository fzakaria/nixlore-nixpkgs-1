From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.11] `addBinToPathHook` and `writableTmpDirAsHomeHook` hooks
Date: Fri, 07 Feb 2025 12:41:49 +0000
Message-ID: <380071.c2642813769@nixpkgs.nixlore.dev>
In-Reply-To: <380071@nixpkgs.nixlore.dev>
References: <380071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380071#issuecomment-2642813769
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to merge this thing as-is now, despite those 2 red statuses on the CI that can be ignored:

- The "Check cherry-picks" is failing because the file `doc/redirects.json` doesn't exist on `release-24.11`.
- The "Vet nixpkgs" is complaining because the hooks are not in `pkgs/by-name`
