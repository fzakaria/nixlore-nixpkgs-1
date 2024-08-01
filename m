From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 01:18:03 +0000
Message-ID: <331355.c2261756255@nixpkgs.nixlore.dev>
In-Reply-To: <331355@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2261756255
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removed the enableUnfree argument; instead users should override the _7zz argument.

What's the rationale for this?  It feels like it leaks a bunch of details about what makes the package free vs. unfree into `all-packages.nix`.  `enableUnfree` seems to be used in a few other places.
