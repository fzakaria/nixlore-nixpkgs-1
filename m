From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: add support for installing pre-release tools
Date: Sat, 18 Jan 2025 10:39:01 +0000
Message-ID: <374663.c2599664171@nixpkgs.nixlore.dev>
In-Reply-To: <374663@nixpkgs.nixlore.dev>
References: <374663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374663#issuecomment-2599664171
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are absolutely correct, @corngood : replacing `--prerelease` with  `--version [...]` does the trick.

I modified the regex in `install.sh`. I tested it by running the `curl` command in a terminal and it works as expected. Not sure how I could test the whole script though.

All commits are now squashed.
