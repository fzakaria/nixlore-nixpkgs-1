From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Fri, 17 Jul 2026 10:11:20 +0000
Message-ID: <287308.c5001937810@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-5001937810
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So IMHO that means the various network stack implementations will still have do work to ensure compatibility and we need to ensure that authors of more specific application level modules MUST not ever reference back to any specific stack, right?

I mean, those are challenges, but we can document those as guidelines and use them as a basis for stewardship and see whether this results in constructive or destructive chaos ... ;)
