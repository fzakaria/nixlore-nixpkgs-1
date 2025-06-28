From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unicode-paracode: does not work since latest python update
Date: Sat, 28 Jun 2025 22:19:43 +0000
Message-ID: <419447.c3016096157@nixpkgs.nixlore.dev>
In-Reply-To: <419447@nixpkgs.nixlore.dev>
References: <419447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419447#issuecomment-3016096157
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, there *are* new releases that work with Python 3.13, they are just not tagged.

The way `unicode` is currently packaged, it'd be auto-upgraded if the upstream tagged a release (though the Unicode version would also need updating). If the upstream doesn't tag releases in the future, I'm not sure what's best, perhaps https://github.com/garabik/unicode/commit/fa4fa6118d68c693ee14b97df6bf12d2fdbb37df should be packaged by commit id, though the master branch contains another bugfix in https://github.com/garabik/unicode/commit/7df103ee988bbfe999f457e23cbc0e954dd0e813.

See also https://github.com/garabik/unicode/issues/27.
