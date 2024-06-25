From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service configuration for keyd is missing CAP_SETGID
Date: Tue, 25 Jun 2024 10:20:00 +0000
Message-ID: <290161.c2188535350@nixpkgs.nixlore.dev>
In-Reply-To: <290161@nixpkgs.nixlore.dev>
References: <290161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290161#issuecomment-2188535350
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things here. 

First of all, I'm not using `keyd` (kanata ftw!) so if any of you (or somebody else) have an interest, the maintainership is available.

Secondly, is there any issues with the group not existing (other than the warning)?

Lastly, the *proper* way to run this is using `DynamicUser = true;` which people have tried but not had much success with. There shouldn't really be any reason why it wouldn't work though.
