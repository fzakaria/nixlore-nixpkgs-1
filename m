From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: accept `nix` directly
Date: Tue, 10 Jun 2025 19:41:01 +0000
Message-ID: <415662.c2960396661@nixpkgs.nixlore.dev>
In-Reply-To: <415662@nixpkgs.nixlore.dev>
References: <415662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415662#issuecomment-2960396661
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Previously we were taking nixVersions and this made external use from the Lix repo's CI annoying.

Also, if you're going to use any of the `ci/` files as entrypoint for something from the Lix side, please consider adding a comment on the respective function for reference. This allows us to keep Lix in mind when changing those interfaces. So far, we have just changed them when needed and only adjusted the respective workflows, but this would potentially break Lix' CI.
