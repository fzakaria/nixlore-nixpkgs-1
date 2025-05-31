From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 1.8.1 -> 1.10.0
Date: Sat, 31 May 2025 10:22:43 +0000
Message-ID: <402392.r2883855969@nixpkgs.nixlore.dev>
In-Reply-To: <402392@nixpkgs.nixlore.dev>
References: <402392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402392#pullrequestreview-2883855969
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, libxkbcommon itself builds.

The transient failure on sdl3 (which is what i was looking at to start with) is not yet fixed, because xmlstarlet fails (https://github.com/NixOS/nixpkgs/pull/412407) and beautifulsoup4 fails (not sure about whether we have a fix there)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
