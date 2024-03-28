From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Avoid top-level `with ...;` in `pkgs/development/node-packages`
Date: Thu, 28 Mar 2024 03:15:46 +0000
Message-ID: <299236.c2024321862@nixpkgs.nixlore.dev>
In-Reply-To: <299236@nixpkgs.nixlore.dev>
References: <299236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299236#issuecomment-2024321862
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aw, that was a particularly nasty one. Good catch.

I'm not certain the change I made was better, though. Since _every_ other reference in this file is for `pkgs`, I strongly suspect that these two _meant_ to be `pkgs` but weren't wired up that way.
