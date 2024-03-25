From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: use explicit name imports in `lib/systems`
Date: Mon, 25 Mar 2024 20:00:18 +0000
Message-ID: <295374.c2018806620@nixpkgs.nixlore.dev>
In-Reply-To: <295374@nixpkgs.nixlore.dev>
References: <295374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374#issuecomment-2018806620
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a quibble (PR is fine), but most of it doesn't seems to be getting rid of `with`? I think explicit `lib.<name>` is fine? Sometimes "qualified name" style like that is easier to read because you don't need to remember what comes from where: "oh, it is calling some `lib` function" is immediately obvious.

Following advice, I also preferred to inherit names from `lib` instead of `builtins` where there was a choice. I also preferred to inherit from `lib` in one place, rather than to have a mixture of `lib.thing` and `inherit (lib) thing`.

The PR did used to include other things and have a description referring to those other things, but I dropped them following feedback.

Still learning how to scope and describe refactor PRs that will get speedy acceptance and merging. This is one of my first ones from a few weeks ago. I appreciate your feedback!
