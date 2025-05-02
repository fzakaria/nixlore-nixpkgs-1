From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/postgresql: move database and user creation into own unit
Date: Fri, 02 May 2025 15:10:36 +0000
Message-ID: <400018.c2847438994@nixpkgs.nixlore.dev>
In-Reply-To: <400018@nixpkgs.nixlore.dev>
References: <400018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400018#issuecomment-2847438994
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed all `postgresql.service` to `postgresql.target` and also ran all affected nixosTests in https://github.com/NixOS/nixpkgs/pull/403645.

But yes, testing was the biggest part, so far - any more testing very much welcome. Don't want to accidentally break anything.
