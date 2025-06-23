From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: init at 0.7.0
Date: Mon, 23 Jun 2025 16:43:15 +0000
Message-ID: <418547.c2997170332@nixpkgs.nixlore.dev>
In-Reply-To: <418547@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547#issuecomment-2997170332
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it fails on Darwin: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15829327941

EDIT: sorry, did not read this in full and thought the error was the same as my local build. nixpkgs-review-gha was having some issues today. Should be fixed in https://github.com/Defelo/nixpkgs-review-gha/pull/15 tho.

I may just disable Darwin for the lib?
