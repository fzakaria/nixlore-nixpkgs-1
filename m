From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.38.3 -> 0.39
Date: Sat, 19 Apr 2025 14:59:51 +0000
Message-ID: <400017.c2816740684@nixpkgs.nixlore.dev>
In-Reply-To: <400017@nixpkgs.nixlore.dev>
References: <400017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400017#issuecomment-2816740684
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While `python3Packages.notmuch` would still be buildable as the sources still linger in another directory upstream, I decided it would be best to drop it, as it has only 2 dependents: one package which hasn't been touched in 10 years and another which has been working on migrating to the successor, `python3Packages.notmuch2` for some time.

Please update `python3Packages.notmuch` to point to the new location instead of simply breaking `afew`. I'm using that package and would prefer it not to be broken.
