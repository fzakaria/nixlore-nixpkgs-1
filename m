From: "AmazinAxel" <AmazinAxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Mon, 24 Feb 2025 03:29:38 +0000
Message-ID: <377334.c2677363561@nixpkgs.nixlore.dev>
In-Reply-To: <377334@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#issuecomment-2677363561
X-GitHub-Login: AmazinAxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im not sure is ok to use : dontCheckForBrokenSymlinks i need to ask for that.

I think it should be fine to use but it should be considered temporary - if you can figure out how to fix the missing symlinks that would be the preferred solution
Other prs have been merged with `dontCheckForBrokenSymlinks` and since this is temporary I think it will be fine - https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646337510
