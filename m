From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: boost186 -> boost187
Date: Sun, 05 Jan 2025 04:31:38 +0000
Message-ID: <369118.c2571497545@nixpkgs.nixlore.dev>
In-Reply-To: <369118@nixpkgs.nixlore.dev>
References: <369118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369118#issuecomment-2571497545
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim The next `staging-next` is imminent, do you think this is worth trying? I’ve seen some projects patch for Boost 1.87 already and it seems like the substantive breaking changes are restricted to a couple libraries so I’m hopeful it won’t be too painful.

(But of course we could wait untlil the Python split is done and do both in one cycle as well.)
