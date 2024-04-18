From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update hash for python bootstrap build
Date: Thu, 18 Apr 2024 09:10:56 +0000
Message-ID: <304879.c2063398319@nixpkgs.nixlore.dev>
In-Reply-To: <304879@nixpkgs.nixlore.dev>
References: <304879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304879#issuecomment-2063398319
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing. This is too big a rebuild for master, and also for staging-next at this time. It also needs validation, since build sits at the core of python packages, so I'm not sure if we should update, if it wasn't integration tested properly.
