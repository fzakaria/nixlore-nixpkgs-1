From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imhex: 1.33.2 -> 1.35.3; fix RUNPATH and formatting
Date: Sun, 30 Jun 2024 03:22:47 +0000
Message-ID: <323501.c2198419004@nixpkgs.nixlore.dev>
In-Reply-To: <323501@nixpkgs.nixlore.dev>
References: <323501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323501#issuecomment-2198419004
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your "cursed fix" worked perfectly! Thanks! Finally, `imhex` works fine on my system.

I've tried to revert #323510 to see if this PR alone was enough but it isn't: `imhex` fails to initialize `GLFW` without the glfw fix.

So to be clear, on my system, both this PR (with the plugin fix) and #323510 were needed for `imhex` to work properly.
