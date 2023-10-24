From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/sway: add enableRealtime option"
Date: Tue, 24 Oct 2023 20:57:14 +0000
Message-ID: <263206.c1778025828@nixpkgs.nixlore.dev>
In-Reply-To: <263206@nixpkgs.nixlore.dev>
References: <263206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263206#issuecomment-1778025828
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand [gamescope module](https://github.com/NixOS/nixpkgs/blob/35d87899f7c8f6fad50447301465d51b5dd87753/nixos/modules/programs/gamescope.nix) uses similar nix wrappers infrastructure with it being disabled by default.

But I am advocating in disabling it by default, because I think the user should be aware of the possible issues.

I just think we should keep the option. We can always improve the implementation.
