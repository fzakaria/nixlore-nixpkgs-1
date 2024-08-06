From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 06 Aug 2024 21:51:01 +0000
Message-ID: <301350.c2272212698@nixpkgs.nixlore.dev>
In-Reply-To: <301350@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2272212698
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I think having to write `{ variables = …; }` would also be bad for user acceptance. Not that a more general interface would be bad to have, but we should have something simple for the common case of “script or patch that needs something parameterized”, and it’s okay to optimize for the common case even if we want to expose something more advanced too.

(Also the Bash functions are more often used to deal with random third‐party files that we don’t control, which I suspect is not so much the main use case of this function.)
