From: "lynatic1337" <lynatic1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sun, 27 Oct 2024 00:55:32 +0000
Message-ID: <351062.c2439786694@nixpkgs.nixlore.dev>
In-Reply-To: <351062@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#issuecomment-2439786694
X-GitHub-Login: lynatic1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions and fixes @zi3m5f @FliegendeWurst, I've included them all in this new revision <3
Additionally I fixed the wrong attributes that somehow made it into this file by accident, the revision before would build the module for **some** kernel but not the kernel used in the system configuration.

edit: fixed the commit and PR titles as well
