From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add withExtensions support
Date: Thu, 26 Sep 2024 22:39:57 +0000
Message-ID: <340468.c2378062638@nixpkgs.nixlore.dev>
In-Reply-To: <340468@nixpkgs.nixlore.dev>
References: <340468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340468#issuecomment-2378062638
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that we can look at how other plugin systems were implemented in nixpkgs like [vim](url) for example.
As a short summary:
It maintains some kind of list of the minimal information needed to generate a plugin and uses that to auto-generate nix expressions for the derivations. If a plugin requires extra dependencies to run, these are expressed it an `override.nix`. This allows for easy updating and maintenance.

The question is rather: Do all plugin downloads need to be sourced from https://archive.org and is there some way we can index them.
