From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Wed, 15 May 2024 16:40:39 +0000
Message-ID: <286380.c2113005055@nixpkgs.nixlore.dev>
In-Reply-To: <286380@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#issuecomment-2113005055
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've marked this PR as a draft since the issue of srcs being hard to be overridden as mentioned by @Scrumplex. However, after spending a significant amount of time with the normal syntax for `srcs`, I haven't been able to figure out how to access a specific source within the package itself. The [docs for lists](https://nixos.org/guides/nix-pills/04-basics-of-language.html#lists) doesn't have anything about accessing a specific index in a list either.
