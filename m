From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Avoid top-level `with ...;` in `pkgs/development/node-packages`
Date: Thu, 28 Mar 2024 16:00:02 +0000
Message-ID: <299236.c2025566966@nixpkgs.nixlore.dev>
In-Reply-To: <299236@nixpkgs.nixlore.dev>
References: <299236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299236#issuecomment-2025566966
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least it's explicit now. But that's again a case for pinging code owners!

I think I mentioned this on another one of these PRs, but I'm relying on ofBorg and codeowners to do the pinging. I don't see anything in this file that indicates who owns it. Your advice on how to go find the relevant folks is appreciated.

I will say: as a prolific and whole-codebase-minded developer, it's pretty frustrating to navigate the implicit and tacit "ownership" in nixpkgs. I don't see anyone actually arguing _positively_ that the current situation is the way it ought to be -- that there should be inconsistent files, styles, approaches, norms, etc throughout the codebase -- but there's a strong pressure to _have that status quo remain_, without ever arguing for it on its own merits.
