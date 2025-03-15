From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: replace SDL with SDL_compat
Date: Sat, 15 Mar 2025 07:40:44 +0000
Message-ID: <389106.c2726312344@nixpkgs.nixlore.dev>
In-Reply-To: <389106@nixpkgs.nixlore.dev>
References: <389106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389106#issuecomment-2726312344
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of these failing builds have a dependency on git, and git tests somehow keeps exploding with multiple cores.
From my testing, this is actually and properly non-breaking.
