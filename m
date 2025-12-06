From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 06 Dec 2025 11:28:57 +0000
Message-ID: <388463.c3619973819@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3619973819
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for testing! You mean `NIX_LDFLAGS` on the `dovecot` package I'm assuming?

and no, currently not ready to merge, need to do the above & fix the release notes merge conflict (26.05 instead of 25.11, the latter of which released) (but besides that I think this is ready, been running Dovecot 2.4 for over half a year)

will fix this when I find time, hopefully in one of the next days :)

if you're feeling adventurous, you can also try https://github.com/NixOS/nixpkgs/pull/410912 :p
