From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: remove unnecessary libpromhttp dependency, fix build
Date: Mon, 30 Dec 2024 02:44:29 +0000
Message-ID: <369142.r2525117941@nixpkgs.nixlore.dev>
In-Reply-To: <369142@nixpkgs.nixlore.dev>
References: <369142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369142#pullrequestreview-2525117941
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Thanks for the fix. Please also remove the `libpromhttp` input from line 9. I remember there being some CI linter step to check for unused args, not sure if it was removed or failed to detect this.
