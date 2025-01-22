From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Wed, 22 Jan 2025 15:19:16 +0000
Message-ID: <359680.c2607529754@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2607529754
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i also managed to make it work with Software encoding, but the quality and latency of doing so it's unbearable. Unfortunately, until nvidia hardware encoding works its not usable, the difference between using alvr on windows and on nix are like day and night for me atm.

Software encoding worked fine for me (before ALVR broke completely on NixOS, didn’t get to try the fix for this issue myself yet). Maybe try increasing the number of encoder threads used?
