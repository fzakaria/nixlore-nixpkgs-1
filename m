From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Wed, 18 Jun 2025 23:32:55 +0000
Message-ID: <417811.c2986027434@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2986027434
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Use `nixpkgs-review --build-args "\-j1"`.
> 
> Is this an issue for hydra too, or just nixpkgs-review?
> 
> I'd prefer to have as many tests enabled as possible, but if this will cause disruption for the package maintainers then disabling is fine too.
> 
> If it can cause problems on hydra, then it should be disabled; no question.

It can cause problems on Hydra as well, depending on timing. Better to disable the file.
