From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: enable `clad` for automatic differentiation and clean CMake flags
Date: Fri, 03 May 2024 00:29:12 +0000
Message-ID: <308497.c2091953299@nixpkgs.nixlore.dev>
In-Reply-To: <308497@nixpkgs.nixlore.dev>
References: <308497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308497#issuecomment-2091953299
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the build with clad is failing https://github.com/NixOS/nixpkgs/pull/308497/checks?check_run_id=24533603142, you may need to sideload via `FETCHCONTENT_SOURCE_DIR_` from a `fetchgit` (e.g. this is how it's done in `arrow-cpp` package).
