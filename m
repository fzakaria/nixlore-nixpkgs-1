From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 24 Nov 2023 05:12:00 +0000
Message-ID: <269551.c1825156965@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1825156965
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I mention nix-autobahn and/or nix-alien?

Not sure, are these common tools one would use? (As in: Is the tool known and used by many or is it just "one of many tools available")

One sentence saying something about these tools being available might be good.

> Should the message be shorter, with a link to a more in-depth discussion online, perhaps in the nixos manual?

I would move parts about packaging to the manual and just link to a new section in the manual. And from that section link to the relevant parts of packaging. Since packaging is usually more complicated then "just run this".
```
2. Write a nix expression for the program to package it
         yourself. Read more in the manual <link>
````
