From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: incomplete caching when a dep with same name is repeated in the lockfile
Date: Sun, 15 Oct 2023 18:10:18 +0000
Message-ID: <261137.c1763464399@nixpkgs.nixlore.dev>
In-Reply-To: <261137@nixpkgs.nixlore.dev>
References: <261137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261137#issuecomment-1763464399
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @lilyinstarlight I just noticed some cases that weren't handled by `npm-lockfile-fix` yet and fixed them in https://github.com/jeslie0/npm-lockfile-fix/pull/3
@lucasew It looks like those fixes should work for your PR, too.
