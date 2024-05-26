From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Sun, 26 May 2024 14:17:28 +0000
Message-ID: <314845.c2132239421@nixpkgs.nixlore.dev>
In-Reply-To: <314845@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#issuecomment-2132239421
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not even sure it was intentional that this used pkgsStatic in the first place — at least https://github.com/nixos/nixpkgs/commit/39769df9dfa63263850e9c4f6f771873b89198b5 doesn't include any explanation.  @domenkozar I'm guessing you don't remember why you did this five years ago, but wanted to give you a heads up.
