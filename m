From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prettier-plugin-toml: drop
Date: Wed, 02 Apr 2025 11:34:13 +0000
Message-ID: <392478.c2772278270@nixpkgs.nixlore.dev>
In-Reply-To: <392478@nixpkgs.nixlore.dev>
References: <392478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392478#issuecomment-2772278270
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the initial message you say that it doesn't come with executables, but how does it matter

I'm removing all `nodePackages` that are broken or not obviously useful (e.g. because of the lack of executable).

> This is not the way the migration should be done.

The migration didn't happen in the almost 2 years since the opening of https://github.com/NixOS/nixpkgs/issues/229475, so it's time to forcefully remove things bit by bit.
I don't care about prettier or this plugin so I won't be the one doing a proper migration in this case.
