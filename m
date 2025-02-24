From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] rocmPackages_6: bump to 6.3.1 and add more packages
Date: Mon, 24 Feb 2025 03:21:42 +0000
Message-ID: <384159.c2677356975@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159#issuecomment-2677356975
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that 6.3.3 was released a few days ago; version 6.3.2 seems to have fixed an issue w.r.t. hipsparse:
`- Fixed the exported hipfort::hipsparse CMake target.`
