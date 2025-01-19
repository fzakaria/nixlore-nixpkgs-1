From: "ozone" <ozone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: bash integration results in undesirable characters (`e]133;C`) before the output of any command in gnome-terminal
Date: Sun, 19 Jan 2025 20:37:08 +0000
Message-ID: <374613.c2601012988@nixpkgs.nixlore.dev>
In-Reply-To: <374613@nixpkgs.nixlore.dev>
References: <374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374613#issuecomment-2601012988
X-GitHub-Login: ozone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't yet realized the integration came from foot itself. Changing this in foot itself makes sense. I totally agree with you on that. I'll try my hand at a PR for foot itself then!

(side note: I'm totally not enamoured with gnome-terminal. I just happened to stumble upon this issue and thought "surely it can't be a hard one to fix" ...which will probably end up written on my tombstone 🤣).
