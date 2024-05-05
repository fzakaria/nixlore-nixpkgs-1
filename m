From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: enable `clad` for automatic differentiation and clean CMake flags
Date: Sun, 05 May 2024 20:59:51 +0000
Message-ID: <308497.c2094948726@nixpkgs.nixlore.dev>
In-Reply-To: <308497@nixpkgs.nixlore.dev>
References: <308497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308497#issuecomment-2094948726
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the build with clad is failing https://github.com/NixOS/nixpkgs/pull/308497/checks?check_run_id=24533603142, you may need to sideload via `FETCHCONTENT_SOURCE_DIR_` from a `fetchgit` (e.g. this is how it's done in `arrow-cpp` package).

Ok, I have done this! Thanks a lot for the idea! It took a bit longer because I figure out some patches necessary to the cmake files, but fingers crossed it works now.
