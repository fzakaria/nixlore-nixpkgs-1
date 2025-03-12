From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Wed, 12 Mar 2025 07:00:35 +0000
Message-ID: <386495.c2716765697@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2716765697
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously blocked because it depended on #386759, but that has been merged four days ago. What is the status on this? Any blockers?

I am also a little concerned about the seemingly flaky tests reported in https://github.com/NixOS/nixpkgs/pull/386759#issuecomment-2707779101. If this becomes a channel blocker over at hydra, things will be ugly.
