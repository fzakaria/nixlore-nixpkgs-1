From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] kanidm-provision: 1.2.1 -> 1.3.0
Date: Sun, 08 Jun 2025 17:51:18 +0000
Message-ID: <415062.c2954198850@nixpkgs.nixlore.dev>
In-Reply-To: <415062@nixpkgs.nixlore.dev>
References: <415062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415062#issuecomment-2954198850
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some conflicts come from https://github.com/NixOS/nixpkgs/pull/411439

Are you sure? After cherry-picking only the `handleTest -> runTest` commit I didn't get conflicts anymore so I would have assumed this to be the only cause.

> maybe also worth a backport?
> 
> EDIT: https://github.com/NixOS/nixpkgs/pull/409310 also looks like a good fix?

Can we do those in separate PRs?
