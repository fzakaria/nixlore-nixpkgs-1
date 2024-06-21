From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Fri, 21 Jun 2024 18:34:22 +0000
Message-ID: <321405.c2183264579@nixpkgs.nixlore.dev>
In-Reply-To: <321405@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#issuecomment-2183264579
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I considered adding the package to the [check-nixfmt workflow](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/check-nix-format.yml?rgh-link-date=2024-06-21T04%3A05%3A47Z), however that'd mean we'd have to format deps.nix too.
> 
> I'd be in favour of adding it, even if we have to reformat deps.nix. Making all the code (including generated code) easier to read will help.

Ok, I've updated the PR to do that then:

- First commit reformats, cleans up some code, and adds nixfmt to the update script
- Second commit adds nexusmods-app to the check-format CI workflow
- Third commit is the main focus of the PR; adding unfree-specific name & description
