From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:59:29 +0000
Message-ID: <272380.r1785073864@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#pullrequestreview-1785073864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is much better than FODs anyway

People generally already complain about Cargo.locks and package-lock.json being to big. Do we really need to make that problem worse?

I also expect the re-use for package to be rather low especially if a package has hundreds of dependencies.

I didn't fully read the entire thread, just overflown it, so sorry if some of the questions where already answered there.
