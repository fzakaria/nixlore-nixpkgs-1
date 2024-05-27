From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bwrap: Unexpected capabilities but not setuid, old file caps config? when run in bspwm
Date: Mon, 27 May 2024 03:22:33 +0000
Message-ID: <312195.c2132572694@nixpkgs.nixlore.dev>
In-Reply-To: <312195@nixpkgs.nixlore.dev>
References: <312195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312195#issuecomment-2132572694
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so this is a shitty temporary fix, but in the meanwhile what i did is copy the bspwm executable to a path in my home and give it cap_sys_nice with setcap.
i then run that executable from my .xinitrc instead of the one made by nixos.

this is ugly, but i'm busy and i can't spend the time to deal with it right now.
