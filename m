From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.7.0-unstable-2024-08-10 -> 0.7.0
Date: Thu, 22 Aug 2024 07:39:47 +0000
Message-ID: <336473.c2303991467@nixpkgs.nixlore.dev>
In-Reply-To: <336473@nixpkgs.nixlore.dev>
References: <336473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336473#issuecomment-2303991467
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not want this one to be merged, as 0.7.0 can not build with rust 1.80.

In this particular case, this is probably shadowed by the fact that the lockfile from a "nightly" build is used.

I'd prefer to now stay on this "nightly" until the next proper release gets published.
