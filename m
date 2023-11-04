From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] python310Packages.urllib3: 1.26.14 -> 1.26.18
Date: Sat, 04 Nov 2023 18:06:06 +0000
Message-ID: <264914.r1713832306@nixpkgs.nixlore.dev>
In-Reply-To: <264914@nixpkgs.nixlore.dev>
References: <264914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264914#pullrequestreview-1713832306
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.05 for testing, Tests from #234410 reveal no new failures on nixos x86_64. 

On macos 10.15 they get as far as building `curio` which has never built successfully on my system anyway :shrug:

Reviewed-by: risicle <risicle@users.noreply.github.com>
