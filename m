From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Mon, 22 Jul 2024 23:02:20 +0000
Message-ID: <328972.c2243954072@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-2243954072
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might help to know some more about your setup to debug this:

1. What model GPU is this happening with?
2. Is the machine in question a laptop or a desktop? (I see your logs say "desktopnix" but asking anyway to make sure)
3. Is the monitor physically connected directly to the GPU's display outputs?

Also, can you SSH into the machine while the screen is frozen?
