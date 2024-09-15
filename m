From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reaper's "Show REAPER resource path in finder/explorer" button is non-functional
Date: Sun, 15 Sep 2024 03:15:55 +0000
Message-ID: <341752.c2351329852@nixpkgs.nixlore.dev>
In-Reply-To: <341752@nixpkgs.nixlore.dev>
References: <341752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341752#issuecomment-2351329852
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code is pretty awful but I managed to make a libswell package and patch it with what was given on the cockos forum, and it appears to work when I override reaper's installPhase and replace the distributed libSwell.so.

[libswell.zip](https://github.com/user-attachments/files/17004472/libswell.zip)

I'm not comfortable enough maintaining packages to maintain this myself, but perhaps it could be incorporated somehow?
