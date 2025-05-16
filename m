From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams.sdl needs maintainers
Date: Fri, 16 May 2025 10:24:08 +0000
Message-ID: <405245.c2886316735@nixpkgs.nixlore.dev>
In-Reply-To: <405245@nixpkgs.nixlore.dev>
References: <405245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405245#issuecomment-2886316735
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed on trimming legacy packages down to the compat wrappers as far as reasonably possible.

FFI wrappers and stuff like pygame would on one hand be nice to have nominally tagged with the team and build-tested in CI so we hear when they break. On the other hand they are only of interest to a relatively small subset of packages so maintaining them would definitely be a chore.
