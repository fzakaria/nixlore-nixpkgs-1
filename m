From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 19.0.1 -> 20.0.0
Date: Mon, 12 May 2025 19:00:30 +0000
Message-ID: <404894.c2873685720@nixpkgs.nixlore.dev>
In-Reply-To: <404894@nixpkgs.nixlore.dev>
References: <404894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404894#issuecomment-2873685720
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arrived here from a quick `git bisect run nix-build -A python312Packages.awkward`[^bisect]; this update seems to have broken `python3.1{2,3}-awkward-2.8.1-dist` on all platforms :/

I don't personally care about either of these packages, just looking for low-hanging zhf fruit and letting you know :eyes: 

[^bisect]: I know that way isn't entirely correct; I've manually verified the results in this case
