From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Sat, 14 Dec 2024 23:20:49 +0000
Message-ID: <328972.c2543373353@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-2543373353
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had this exact issue as well, but with a GTX 1050Ti instead. The [workaround](https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-2243859966) solved the problem (at least temporarily).

I'm still using X11 with DWM, not sure if that's relevant. No wayland (yet).

I'm willing to do more testing to get this fixed, let me know what to try out!
