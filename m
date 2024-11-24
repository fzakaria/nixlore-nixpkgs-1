From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.7.2 -> 0.7.3
Date: Sun, 24 Nov 2024 20:29:56 +0000
Message-ID: <358785.c2496216972@nixpkgs.nixlore.dev>
In-Reply-To: <358785@nixpkgs.nixlore.dev>
References: <358785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358785#issuecomment-2496216972
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to break decryption when goolm is enabled, but goolm is neither officially endorsed by us or upstream right now so that's not a blocker (goolm worked really well in 0.7.2 for me so far). Switching back to libolm and then testing again.

Edit: I can't decrypt without goolm either after updating, hm, will investigate if it's an issue in my setup

Edit 2: It was unrelated to the update and just caused by the update-related restart. I still had an active buggy Element X sessions that mautrix was encrypting for. Goolm still working fine!
