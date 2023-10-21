From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Generate and refine documentation for `lib.customisation`
Date: Sat, 21 Oct 2023 14:41:19 +0000
Message-ID: <262301.c1773813707@nixpkgs.nixlore.dev>
In-Reply-To: <262301@nixpkgs.nixlore.dev>
References: <262301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262301#issuecomment-1773813707
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have fixed conventions for type annotations and I'd caution to go slowly about them.

I've observed people literally getting scared away from Nix documentation because it assumes familiarity with Haskell culture or uses its conventions without explicit explanation.

We definitely should start a section where the notation is explained, and until then I'm inclined toward verbose rather than symbolic names. I also think it's fine to experiment a bit at the cost of temporary inconsistencies, and fix them up once the bikeshedding converges into written-down rules.

But let's not worry about it in this PR.
