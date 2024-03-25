From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchWithRocm: fix build
Date: Mon, 25 Mar 2024 22:53:35 +0000
Message-ID: <298609.c2019058513@nixpkgs.nixlore.dev>
In-Reply-To: <298609@nixpkgs.nixlore.dev>
References: <298609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298609#issuecomment-2019058513
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I found out that those runtime errors involving `hip-common` were expected, since I only had nanoGPT working with the `--compile=False` flag.

So the right solution for now should be to go back to `rocmPackages_5` and leave HIP alone.
This PR also has some commits to fix missing or erroneous deprecation warnings for ROCm 6.0.

I'm running `nixpkgs-review` for this now.
