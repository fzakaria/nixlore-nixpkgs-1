From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx has been removed. Need to decide next steps.
Date: Sun, 06 Oct 2024 01:54:42 +0000
Message-ID: <345758.c2395256560@nixpkgs.nixlore.dev>
In-Reply-To: <345758@nixpkgs.nixlore.dev>
References: <345758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345758#issuecomment-2395256560
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, "nothing happened to the source code" is at least a doubtful sentence. The original repo disappeared, the best we have is a backup.
And, since at least the xz-incident, second-hand source code is less reliable.

Second, NUR is just a migration, not a huge downgrade.

Third, IMnsHO Nixpkgs is a database for scripting and metadata for fresh and pristine software. "Fresh" is a bit malleable - the monorepo has some useful abandonware -, on the other hand "pristine" has a more clear cut definition.

When the source code disappears, arguably it can no longer be treated as pristine.
This conclusion can be  drawn from the recent guidelines for adding packages: https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package

> Is the package ready for general use? We don't want to include projects that are too immature or are going to be **abandoned** immediately. In case of doubt, **check with upstream**.

Bold mine.

Further I have written at length about this months ago: 
- https://github.com/NixOS/nixpkgs/pull/293312
- https://github.com/NixOS/nixpkgs/pull/295587
