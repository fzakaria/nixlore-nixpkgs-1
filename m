From: "kylecarbs" <kylecarbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] coder: fix update.sh for stable release
Date: Tue, 30 Apr 2024 00:29:31 +0000
Message-ID: <307861.c2083942040@nixpkgs.nixlore.dev>
In-Reply-To: <307861@nixpkgs.nixlore.dev>
References: <307861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307861#issuecomment-2083942040
X-GitHub-Login: kylecarbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj this fixes the update logic. Previously, I had improper logic fetching the latest release.

I also went ahead and added myself as a maintainer. Let me know if you want me to separate that change into a new PR. I figured it was best to update the package properly as part of this change because it's presently improper in master.
