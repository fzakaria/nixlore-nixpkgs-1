From: "reasonings" <reasonings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Application Menu Does not Refresh List when Applications added/removed
Date: Sat, 02 Mar 2024 02:01:34 +0000
Message-ID: <292632.c1974191607@nixpkgs.nixlore.dev>
In-Reply-To: <292632@nixpkgs.nixlore.dev>
References: <292632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-1974191607
X-GitHub-Login: reasonings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A workaround (for now) is to manually run `rm ~/.cache/ksycoca*` (or add it to your activation scripts, lol) after every `nixos-rebuild`, and this should take care of things.

When I add it to my activation scripts, it does remove it, but it never comes back. All icons go blank and the only way to get them back is to reboot.
