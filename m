From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea-actions-runner: error="unauthenticated: unregistered runner" unless .runner is deleted
Date: Wed, 25 Feb 2026 10:38:28 +0000
Message-ID: <408019.c3958335053@nixpkgs.nixlore.dev>
In-Reply-To: <408019@nixpkgs.nixlore.dev>
References: <408019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408019#issuecomment-3958335053
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing your findings. Looks like an interesting issue. For troubleshooting I would probably install it and then inspect those directories. Maybe there is a folder along the path missing so it silently fails to create and then cannot access/overwrite/remove `.runner`?

I‘ll put it in my backlog of things to look into but I‘m a little overcommitted already and a novice in terms of Nix so don‘t expect anything anytime soon. ^^
