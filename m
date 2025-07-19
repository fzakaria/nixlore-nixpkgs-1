From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/onlyoffice: Fails to Activate Only Office
Date: Sat, 19 Jul 2025 10:23:46 +0000
Message-ID: <384842.c3092241495@nixpkgs.nixlore.dev>
In-Reply-To: <384842@nixpkgs.nixlore.dev>
References: <384842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384842#issuecomment-3092241495
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeap - Here ir is: https://github.com/WCBRpar/systems/tree/onlyoffice-test

Gotcha. I can't build that right now since I don't have agnix/home-manager channels set up like that. 

AFAICS the `X-Frame-Options` problem does not have anything to do with onlyoffice, and is just because you have `add_header X-Frame-Options DENY;` twice in your `services.nginx.appendHttpConfig`. I'm not sure where the `x-content-type-options` error is coming from, though.

> I've fixed it locally.

What fix did you apply locally?
