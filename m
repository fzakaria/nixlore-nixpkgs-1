From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: fix on aarch64-darwin
Date: Mon, 15 Jan 2024 21:59:02 +0000
Message-ID: <281218.c1892807285@nixpkgs.nixlore.dev>
In-Reply-To: <281218@nixpkgs.nixlore.dev>
References: <281218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281218#issuecomment-1892807285
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken with actual test errors now that I've built it on the community aarch64-darwin machine: https://gist.github.com/lf-/2e7685146861f71795c66f45bd6d6cf7

Nevertheless imo this should be merged. Not sure what to do about the tests. At least one of them looks suspiciously like it is simply broken on darwin due to upstream. My inclination is to just disable them and deal with it later, but shrug.
