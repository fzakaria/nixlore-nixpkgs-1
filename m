From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Fri, 29 Dec 2023 06:46:31 +0000
Message-ID: <263345.c1871790218@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#issuecomment-1871790218
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this would be a bit complicated to do. Probably better to keep it to a future PR if necessary. Also if we make an update script for buildDartApplication and buildFlutterApplication it wouldn't really matter.

I'm not too keen in the idea of reducing granularity for just a little convenience. IIRC, running a build with blank hashes and `--keep-all` should be enough to get all the hashes in one hit.

This would also require custom fetching logic, as I don't think there's any off-the-shelf solution to make a FOD out of multiple Git repositories.
