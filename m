From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Tue, 16 Jul 2024 12:21:23 +0000
Message-ID: <323958.c2230752998@nixpkgs.nixlore.dev>
In-Reply-To: <323958@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#issuecomment-2230752998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would still like to hear what you think about my two other reviews (renaming this package to `paperlib-bin` and exposing binary packages for all systems via `passthru`). It is confusing to see them marked "resolved" with no changes or comments added.

That is not what we are generally doing. This is usually reflected by meta.sourceProvonance and we only have the -bin suffix if there are two packages.
