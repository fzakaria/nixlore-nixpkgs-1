From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sat, 24 Aug 2024 10:14:10 +0000
Message-ID: <335666.c2308309663@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#issuecomment-2308309663
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we can check whether variable is defined with `declare -p var` (i.e. add an `else` branch for the check that we already have).

Yeah, I thought about that, too. That would us a consistent result, i.e. would mean that `patchFlags = []` would consistently **not** use the default value. While this is something that I think would make the most sense on a greenfield, it is a breaking change, which I'm not sure whether we should introduce here.
