From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Mon, 30 Mar 2026 17:37:08 +0000
Message-ID: <409306.c4156866945@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-4156866945
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, both are valid reasons not to process the LANGUAGE option. This thread contains a lot of discussion on that matter.

I wrote that before the edit to the message above. I still maintain that coming up with better docs for this option is a really difficult affair that almost necessarily entails having to be extremely verbose for something that people who don't maintain this module won't need to know, and the current docs will generally work for users of the module. Not to discourage anyone from trying, but even if my comment above was the documentation for this option (in which I try to simplify everything as much as I can while not leaving out any major details), it's bound to scare off some into thinking this option is more complex than it is, and it's for a environment variable that not many use to begin with (basically only relevant if you want a priority list of translations, or specific translations for which there is no locale, which are themselves significantly more fringe).
