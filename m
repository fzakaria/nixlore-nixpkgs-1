From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: refactor to support finalAttrs pattern
Date: Sat, 16 Nov 2024 18:27:14 +0000
Message-ID: <354999.c2480720432@nixpkgs.nixlore.dev>
In-Reply-To: <354999@nixpkgs.nixlore.dev>
References: <354999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354999#issuecomment-2480720432
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For easier review, could you format the file with nixfmt-rfc-style first and then make the appropriate changes for finalAttrs?

It was originally like that, however I had to rebase and merged them together temporarily. Will separate them again.

> And do make the changes atomically in seperate commits.
> 
> Like:
> 
>     1. Support finalAttrs pattern
> 
>     2. Improve overridebility

The reverse order would be better for me better: the support finalAttrs pattern was just 2 lines of change after having done the refactoring for overridability.
