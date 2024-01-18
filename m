From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix build for rust v1.75
Date: Thu, 18 Jan 2024 12:41:34 +0000
Message-ID: <281023.c1898408384@nixpkgs.nixlore.dev>
In-Reply-To: <281023@nixpkgs.nixlore.dev>
References: <281023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281023#issuecomment-1898408384
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I'm actually confused, because I just rechecked and that cached build is correct. So it's not required, as hydra-check is correctly reporting, but I don't think the backport will hurt. If anything it'll fix the version label in stable.
