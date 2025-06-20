From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vintagestory: 1.20.11 -> 1.20.12, improve perf, add dtomvan as maintainer
Date: Fri, 20 Jun 2025 14:03:09 +0000
Message-ID: <414847.c2991759824@nixpkgs.nixlore.dev>
In-Reply-To: <414847@nixpkgs.nixlore.dev>
References: <414847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414847#issuecomment-2991759824
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well most of them are best practices/niceties. I can remove them if you want. The most important parts are just the update and the `mesa_glthread=true`, because it really helps with squeezing the most FPS out of OpenTK, which I could really use on my system with a 10 year-old GPU. The game is meant to run well on older hardware, and this is a recommended setting from the wiki in order to do that on Linux.
