From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Tue, 06 Aug 2024 18:07:24 +0000
Message-ID: <332733.c2271859113@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#issuecomment-2271859113
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They're wrapped, and you can't pass arguments to the wrapped binary through the shell, as they'd be sent to the wrapper program instead.

I doubt that's true. Do you have an example of a command that doesn't work?
