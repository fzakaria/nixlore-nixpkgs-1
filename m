From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: add warning for startx
Date: Wed, 12 Jun 2024 14:20:02 +0000
Message-ID: <310880.c2163140420@nixpkgs.nixlore.dev>
In-Reply-To: <310880@nixpkgs.nixlore.dev>
References: <310880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310880#issuecomment-2163140420
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning here doesn't cause any blocking issues, but would be an annoyance for somebody who has it working. As the creator of this PR, I definitely feel bad about that (sorry!).

I didn't reproduce it, but I take @rnhmjoj's word that it does work if doing the necessary import of the DISPLAY and other environment variables. The issue is, I can see a lot of people don't do that. The only place this is documented is on the wiki I think(?). I didn't come across it when trying to get it working.

Maybe the startx approach is for really advanced users anyway, and they should expect to have to figure out things like this on their own. I think detecting it at runtime is probably the only way that would work, not sure how to do that exactly.
