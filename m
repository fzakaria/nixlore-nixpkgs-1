From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2505: mention nvidia package change, add warning to Sway
Date: Tue, 07 Jan 2025 15:33:45 +0000
Message-ID: <371728.c2575591823@nixpkgs.nixlore.dev>
In-Reply-To: <371728@nixpkgs.nixlore.dev>
References: <371728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371728#issuecomment-2575591823
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I disagree with adding a mostly hidden special case for sway. It goes against the intent of #365711, and it adds a new hidden way for hardware.nvidia.package to change that isn't documented anywhere. I believe that my issue was a communication issue, not a technical one like this is trying to solve.

Is it appropriate to add a warning if sway and nvidia are enabled and the nvidia driver version is <=550? I believe this way will help existing users learn how to fix their setup (if they accidentally relied on stable==latest), and may help prospective sway users learn that newer nvidia drivers are needed (instead of hiding it behind automagic).
