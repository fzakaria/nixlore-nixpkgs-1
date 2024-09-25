From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.17.5 -> 1.18.0
Date: Wed, 25 Sep 2024 22:27:17 +0000
Message-ID: <344536.c2375377018@nixpkgs.nixlore.dev>
In-Reply-To: <344536@nixpkgs.nixlore.dev>
References: <344536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344536#issuecomment-2375377018
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package now needs a new dependency `@detachhead/ts-helpers`, so the `package.json` and the lockfile must be changed accordingly.
> 
> I was thinking of creating the `package-lock.json` in another derivation. Would that be OK?

I am unfortunately not familiar at all with the node ecosystem. Maybe, try to ask someone in the _nixpkgs contributors_ room.
But anyway, if you are confident in your choice and if it works fine, let's go for it, we don't need to ask the permission to anyone else.
