From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stp: 2.3.3 -> 2.3.4; fix tests; fix aarch64 compatibility; fix Python bindings; fix Darwin compatibility
Date: Mon, 18 Nov 2024 04:58:19 +0000
Message-ID: <348447.r2441535197@nixpkgs.nixlore.dev>
In-Reply-To: <348447@nixpkgs.nixlore.dev>
References: <348447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348447#pullrequestreview-2441535197
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, it builds. Probably should add a dev output so `$out/include` and `$out/lib/cmake` gets split out into it.
