From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 7.7.5
Date: Mon, 30 Jun 2025 06:16:18 +0000
Message-ID: <420698.c3017932303@nixpkgs.nixlore.dev>
In-Reply-To: <420698@nixpkgs.nixlore.dev>
References: <420698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420698#issuecomment-3017932303
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that TTS works for languages that are not English. I added `spacy-models.en_core_web_sm` and now English TTS does work. `/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3: No module named pip` was caused by it being missing.

That said, the TTS audio is very stuttery on my end (any languages), while it works fine on the flatpak build. Do you have any ideas about that?

Also bumped to `7.0.1` https://github.com/Jeffser/Alpaca/compare/7.0.0...7.0.1.
