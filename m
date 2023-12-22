From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: single-instance not properly working
Date: Fri, 22 Dec 2023 22:38:12 +0000
Message-ID: <276031.c1868111130@nixpkgs.nixlore.dev>
In-Reply-To: <276031@nixpkgs.nixlore.dev>
References: <276031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276031#issuecomment-1868111130
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't currently have a NixOS system to try this on but why do you need to copy the .desktop file? Can't you just add kitty to `environment.systemPackages`?

Because I need to add the `-1` flag. Btw I'm using the kitty home-manager module, that is how it is installed, although my home-manager is using userPkgs and globalPkgs.
