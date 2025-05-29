From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Thu, 29 May 2025 22:20:04 +0000
Message-ID: <374771.c2920711212@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2920711212
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that on a Flakes based setup, you can easily import modules from a different branch/channel. 

Example: https://github.com/JohnRTitor/nix-conf/commit/e4a4858e883e869b0918fe87eb131b61bcda6f63

You just need to add another flake input with the master branch (since it's merged to master) and import it like how I did it. 

Then you can use the option normally. You'd need to revert it of course, once it reaches unstable as both option declarations will conflict.
