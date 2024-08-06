From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Tue, 06 Aug 2024 18:20:01 +0000
Message-ID: <332733.c2271881060@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#issuecomment-2271881060
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I doubt that's true. Do you have an example of a command that doesn't work?

Not with this package, but I have once (23.05) tried using `google-chrome --proxy-server=127.0.0.2:8080` before I switched to a system-wide proxy. As you're supposed to overlay the package with that argument instead of calling it in the command line, Google Chrome never received that argument, and thus didn't use my proxy.

I assume the author has faced a similar scenario, but the package didn't have an attribute to override.
