From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pipewire with gstreamerSupport = false;
Date: Sat, 03 Aug 2024 13:38:48 +0000
Message-ID: <328854.c2266715192@nixpkgs.nixlore.dev>
In-Reply-To: <328854@nixpkgs.nixlore.dev>
References: <328854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328854#issuecomment-2266715192
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No one's _blocking_ people from overriding.

It's just a bad idea to have some flags we haven't even looked at in months and pretend we support them by including them in the expression. Or in other words, keeping the flags is shipping broken code if people don't maintain them.
