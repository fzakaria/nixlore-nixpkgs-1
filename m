From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swayosd service file and dbus is broken
Date: Fri, 09 Feb 2024 21:27:17 +0000
Message-ID: <287578.c1936626001@nixpkgs.nixlore.dev>
In-Reply-To: <287578@nixpkgs.nixlore.dev>
References: <287578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287578#issuecomment-1936626001
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> see logs

I don't see any.



> I set `services.swayosd.enable = true;` on home manager and the service doesn't work.

So this is a home-manager problem and not a Nixpkgs one. If it actually is the latter, then please reproduce without home-manager.
