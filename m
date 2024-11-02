From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: disable xev{e,d} when under 7.1
Date: Sat, 02 Nov 2024 19:18:29 +0000
Message-ID: <353198.c2453101910@nixpkgs.nixlore.dev>
In-Reply-To: <353198@nixpkgs.nixlore.dev>
References: <353198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353198#issuecomment-2453101910
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Handbrake actually want `-full`? It seems dubious, and it’ll likely cause more annoying drift like this in future.

Handbrake does compile and run without `-full`, but I don't know it well enough to know if any features are missing without it
