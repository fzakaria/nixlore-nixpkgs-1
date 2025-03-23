From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netpbm: Unbreak on macOS and unblock NixOS tests on macOS
Date: Sun, 23 Mar 2025 11:22:49 +0000
Message-ID: <391581.c2746155522@nixpkgs.nixlore.dev>
In-Reply-To: <391581@nixpkgs.nixlore.dev>
References: <391581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391581#issuecomment-2746155522
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see these are actual new build failures. FWIW `netpbm` compiles fine for me in on `aarch64-darwin` on master which is kinda confusing me. As the package doesn't seem to be broken to me in the first place? Did some other PR land that fixes this issue in the meantime?

I'll try to get some builds logs.  But you can reproduce this by running `nixpkgs-review` yourself
