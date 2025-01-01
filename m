From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nbmake: disable parallelism
Date: Wed, 01 Jan 2025 14:52:15 +0000
Message-ID: <369950.c2567038396@nixpkgs.nixlore.dev>
In-Reply-To: <369950@nixpkgs.nixlore.dev>
References: <369950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369950#issuecomment-2567038396
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Now the python311 version is cached for me too, but when rebuilding on nixos-unstable 1-2 days ago, it attempted to build locally:

![2025-01-01_15-29](https://github.com/user-attachments/assets/c82b188f-d1be-4b8f-aaa5-11b4343bf80b)

If this failure is so rare it shouldn't happen in the future (or at least the package will be cached), then I'm fine without disabling the tests as they can be useful to catch other failures. I think we should keep https://github.com/NixOS/nixpkgs/pull/369950/commits/c8cc094c305b2408f69f92e3b60150501466f740 for local builds, it would only cost us about an extra minute of build time.


(by the way where do you see that table with eval columns and package rows? What I did before is go on hydra.nixos.org -> nixpkgs -> trunk -> choose an eval -> search for package)
