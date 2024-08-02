From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Fri, 02 Aug 2024 08:09:44 +0000
Message-ID: <326633.c2264819002@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#issuecomment-2264819002
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting — this should have failed CI, but didn't.  llvmPackages_git is defined in aliases.nix, to stop it being used inside Nixpkgs.  OfBorg should have caught this, but for some reason didn't catch it — I'm not really sure how that could have happened.
