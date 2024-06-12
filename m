From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: add warning for startx
Date: Wed, 12 Jun 2024 03:44:22 +0000
Message-ID: <310880.c2162046882@nixpkgs.nixlore.dev>
In-Reply-To: <310880@nixpkgs.nixlore.dev>
References: <310880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310880#issuecomment-2162046882
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj, thanks for sharing your configuration! I tried to recreate my previous .xinitrc/startx environment but I long since moved to using a display manager and it's too much effort to go back.

I take your word for it that it works. In light of this, my earlier commit was a mistake. What do you recommend, should we just revert it, or is there some way to warn if those needed commands are not done (I'm guessing probably not). Probably just removing the warning is the best course of action...
