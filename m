From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: set rpath during installation; add tests
Date: Thu, 08 May 2025 18:23:54 +0000
Message-ID: <405305.c2863901371@nixpkgs.nixlore.dev>
In-Reply-To: <405305@nixpkgs.nixlore.dev>
References: <405305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405305#issuecomment-2863901371
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know too little darwin things to judge whether this indicates actual breakage on darwin or just a failed check. But it does make sense to disable the checks on darwin. We previously didn't have *any* checks, so having linux checks is already a massive improvement.
