From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Wed, 14 Aug 2024 20:26:35 +0000
Message-ID: <301350.c2289812850@nixpkgs.nixlore.dev>
In-Reply-To: <301350@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2289812850
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into two things so far that might motivate a `replaceVarsWith` function:

1. `isExecutable = true`, so that the replacement has the executable bit set.
2. Exceptions for the check phase: if the replacements are done in two phases, that's a blocker.

I'm just skipping derivations that have these properties.
