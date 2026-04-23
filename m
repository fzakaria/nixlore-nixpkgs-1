From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Thu, 23 Apr 2026 16:36:03 +0000
Message-ID: <379864.c4306136670@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#issuecomment-4306136670
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see how that alternative is "failing louder". It just adds unnecessary complexity and it will still fail during runtime anyways.

I think just running one of the example scripts from https://github.com/docopt/docopts/tree/master/examples during `checkPhase` should be more than good enough.

EDIT: Wow, didn't realize that this is *a year old*... I don't think the author even uses Nix anymore. Nixpkgs review cycles are truly insane sometimes. Can I adopt this PR?
