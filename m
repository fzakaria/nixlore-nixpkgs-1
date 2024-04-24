From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc-nolibgcc: ADVISORIES part of 2.39-master.patch seems broken
Date: Wed, 24 Apr 2024 11:30:15 +0000
Message-ID: <306437.c2074727974@nixpkgs.nixlore.dev>
In-Reply-To: <306437@nixpkgs.nixlore.dev>
References: <306437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306437#issuecomment-2074727974
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future contributions, changes like that can't be merged as-is to `master` since it's a mass-rebuild. These usually go to `staging`.

I already fixed the issue in https://github.com/NixOS/nixpkgs/pull/303868 (also provided a `git` command that excludes `ADVISORIES` when generating the patch file to make sure it doesn't appear again) which will appear in `master` soonish.
