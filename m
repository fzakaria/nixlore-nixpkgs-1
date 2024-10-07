From: "joshheinrichs-shopify" <joshheinrichs-shopify@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: move credential helpers to exec path
Date: Mon, 07 Oct 2024 23:44:44 +0000
Message-ID: <346556.c2398185378@nixpkgs.nixlore.dev>
In-Reply-To: <346556@nixpkgs.nixlore.dev>
References: <346556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346556#issuecomment-2398185378
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I first encountered this just running `git fetch` with a profile that wasn't on my `PATH`, but I think this would also affect things like `git maintenance` which sets up a job in launchd, and likely won't have `PATH` configured by default. This would likely affect maintenance tasks running via systemd too if folks were relying on `git-credential-netrc`.
