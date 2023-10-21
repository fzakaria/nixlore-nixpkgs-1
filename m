From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debugpy halts any build at the check phase
Date: Sat, 21 Oct 2023 06:22:03 +0000
Message-ID: <262000.c1773690804@nixpkgs.nixlore.dev>
In-Reply-To: <262000@nixpkgs.nixlore.dev>
References: <262000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262000#issuecomment-1773690804
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you still able to reproduce this? I'm guessing that it was either affected indirectly by a dependency or the tests non-deterministically hang. 

Hydra is building it fine now, but there was a point where it also hanged: https://hydra.nixos.org/build/236258670.
