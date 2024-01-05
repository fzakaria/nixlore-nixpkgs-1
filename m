From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ytmdl
Date: Fri, 05 Jan 2024 18:47:48 +0000
Message-ID: <278376.c1879116891@nixpkgs.nixlore.dev>
In-Reply-To: <278376@nixpkgs.nixlore.dev>
References: <278376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278376#issuecomment-1879116891
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bisection you did doesn't make sense, changing the version of `yt-dlp` would not cause
`/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3.11: No module named pip`

And no, the commit is [on staging-next as well](https://github.com/NixOS/nixpkgs/commits/staging-next/?author=marsam&since=2023-12-29&until=2023-12-29)
