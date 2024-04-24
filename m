From: "davean" <davean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update hash for python bootstrap build
Date: Wed, 24 Apr 2024 19:56:18 +0000
Message-ID: <304879.c2075733400@nixpkgs.nixlore.dev>
In-Reply-To: <304879@nixpkgs.nixlore.dev>
References: <304879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304879#issuecomment-2075733400
X-GitHub-Login: davean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for noticing. This is too big a rebuild for master, and also for staging-next at this time. It also needs validation, since build sits at the core of python packages, so I'm not sure if we should update, if it wasn't integration tested properly.

This was a fairly big deal, is there any plans to protect from it happening again?
