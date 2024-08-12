From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Mon, 12 Aug 2024 12:25:01 +0000
Message-ID: <333546.c2283832165@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2283832165
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo Bit of a bummer indeed,  I had a similar issue here #320122, where I had to backtrack from source-based derivation to a bin-based one, as we cannot compile Metal shaders without Xcode (yet!).

Going to double check what happens later today, and come back to you!
