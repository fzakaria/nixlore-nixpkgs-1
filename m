From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: remove __attrsFailEvaluation
Date: Thu, 04 Jul 2024 16:17:35 +0000
Message-ID: <323854.c2209303149@nixpkgs.nixlore.dev>
In-Reply-To: <323854@nixpkgs.nixlore.dev>
References: <323854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323854#issuecomment-2209303149
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for these PRs you made, they seem to be part of an incomplete effort by someone who's left GitHub, so we could either finish that work or remove it. Until someone wants to lead such an effort, I think it's better to keep the code clean, and it's easy enough to re-add something like this when needed.

Thanks for merging. The ghost was (as you likely know) `@amjoseph-nixpkgs`, and the work was attempting to make the eval checks faster. I think this is a good goal, and the test (`pkgs/test/release/default.nix`) means it _could_ be checked in CI. I see no evidence that it currently is, but I definitely could be missing something.

The set of PRs is motivated by the same sentiment you expressed -- "it's better to keep the code clean" -- and if the test passes with the code removed, all the better.
