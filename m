From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-multiple-choice: add missing runtime dependencies
Date: Sat, 03 Jan 2026 21:29:17 +0000
Message-ID: <380878.c3707369899@nixpkgs.nixlore.dev>
In-Reply-To: <380878@nixpkgs.nixlore.dev>
References: <380878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380878#issuecomment-3707369899
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a ping on this PR, I've just been hit by the missing dependency on NetCUPS (and needless to say that printing is a must-have for auto-multiple-choice) and the broken layout verification. I'm not a Nix expert, but basic testing with this PR indeed gives me a `auto-multiple-choice` executable with layout verification and a printing dialog (I didn't actually check printing since I don't have a physical printer at hand yet).
