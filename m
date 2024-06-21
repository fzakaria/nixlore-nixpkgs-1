From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Fri, 21 Jun 2024 04:05:47 +0000
Message-ID: <321405.c2181961688@nixpkgs.nixlore.dev>
In-Reply-To: <321405@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#issuecomment-2181961688
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I considered adding the package to the [check-nixfmt workflow](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/check-nix-format.yml?rgh-link-date=2024-06-21T03%3A33%3A18Z), however that'd mean we'd have to format deps.nix too.

I'd be in favour of adding it, even if we have to reformat deps.nix. Making all the code (including generated code) easier to read will help.
