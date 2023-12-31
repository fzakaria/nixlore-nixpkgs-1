From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: allow for user-provided (`.overrideAttrs`) out-of-tree patches to be passed to chromium-unwrapped
Date: Sun, 31 Dec 2023 02:02:06 +0000
Message-ID: <276884.c1872648479@nixpkgs.nixlore.dev>
In-Reply-To: <276884@nixpkgs.nixlore.dev>
References: <276884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276884#issuecomment-1872648479
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your thoughts @primeos.

I have spent a while looking around before reporting this issue and unfortunately everything I have tried didn't work. As @emilylange pointed above, unfortunately I can't get a properly wrapped chromium derivation in the way things currently structured. So we are back to square one.

> A Chromium refactoring is probably not the best way to get started - I guess it would be best to start with cleanups / regular maintenance before making better changes (also helps getting familiar with the code, learning who to ping, etc.).

I have a lot of dev experience outside of Nix, so I am sure I will be fine, I just would like to understand the direction we want to move towards. Considering the need to refactor things has been mentioned multiple times I assume people have some (perhaps vague) ideas where this should be moving and would like to hear what those ideas are. So please share any thoughts on this and let's see if I can take any steps to move us in the right direction, under your careful guidance of course.
