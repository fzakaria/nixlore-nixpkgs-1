From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Fri, 05 Jan 2024 22:14:46 +0000
Message-ID: <278162.c1879318414@nixpkgs.nixlore.dev>
In-Reply-To: <278162@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#issuecomment-1879318414
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @arthsmn optional: we can add a version test to prevent `cannot execute: required file not found` issue that i've just found
> 
> Sadly the command does not have any flag like this, we could deal with the standard error message but I think that with this postInstall part it should be fine.

I can see why version test is not worth the effort now.

I guess manual testing is adequate for now
