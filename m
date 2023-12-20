From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rstudio: 2023.09.0+463 -> 2023.12.0+369
Date: Wed, 20 Dec 2023 14:52:29 +0000
Message-ID: <275649.c1864608919@nixpkgs.nixlore.dev>
In-Reply-To: <275649@nixpkgs.nixlore.dev>
References: <275649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275649#issuecomment-1864608919
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps, but according to that thread it was an issue of gcc being too old: I don’t think we have this problem here?

it is a bit strange though yes. Your current PR commit compiles on aarch64-darwin, so I wonder whether some specific gcc related imports in `nativeBuildInputs` could resolve on linux platforms. A wild guess because I am quite a nix beginner.
