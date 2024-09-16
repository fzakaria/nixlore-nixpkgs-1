From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: 3.56.0 -> 3.57.0
Date: Mon, 16 Sep 2024 17:45:45 +0000
Message-ID: <340390.c2353538085@nixpkgs.nixlore.dev>
In-Reply-To: <340390@nixpkgs.nixlore.dev>
References: <340390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340390#issuecomment-2353538085
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> r-ryantm does automatic updates, here are the logs: https://r.ryantm.com/log/lms/
> 
> If the default updater does not work, consider:
> 
> ```nix
> passthru.updateScript = nix-update-script { };
> ```
> 
> but i do not think that fixes this case.

I didn't know that. cool!
yeah, it probably won't work for this package as it is. but at least I know where to look at. 
Thanks 👍
