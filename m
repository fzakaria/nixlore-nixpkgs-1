From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 16:39:13 +0000
Message-ID: <414776.c2952735684@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2952735684
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a legacy flag, given that pretalx is supposed to raise an error when the site url does not use https.

https://github.com/pretalx/pretalx/blob/f814ae6b4ea5dfe44d66f41793726930464dc616/src/pretalx/common/checks.py#L133-L141

Can I ask, what is your upstream proxy? And can you proxy TCP instead of HTTP?
