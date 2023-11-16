From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `splice` to splice a single derivation
Date: Thu, 16 Nov 2023 11:00:41 +0000
Message-ID: <267792.c1814221717@nixpkgs.nixlore.dev>
In-Reply-To: <267792@nixpkgs.nixlore.dev>
References: <267792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267792#issuecomment-1814221717
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> iirc ofborg hardly exercises the cross compilation code paths

Yeah but there's no change in that because the function isn't used yet

I was concerned about the lib/customisation changes but the perf impact looks neglible
