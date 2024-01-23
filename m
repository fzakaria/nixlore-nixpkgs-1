From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tor-browser: 13.0.8 -> 13.0.9, mullvad-browser: 13.0.7 -> 13.0.9
Date: Tue, 23 Jan 2024 19:39:22 +0000
Message-ID: <283289.c1906799618@nixpkgs.nixlore.dev>
In-Reply-To: <283289@nixpkgs.nixlore.dev>
References: <283289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283289#issuecomment-1906799618
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've still got the same issue that I've mentioned in #282586.
Running the browsers from my local branch fails with a segfault. This PR doesn't introduce the error, it was already broken before. Nonetheless I'm looking into it.
