From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: restore the ability to find ambient programs
Date: Mon, 12 Aug 2024 21:59:27 +0000
Message-ID: <333642.c2284975434@nixpkgs.nixlore.dev>
In-Reply-To: <333642@nixpkgs.nixlore.dev>
References: <333642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333642#issuecomment-2284975434
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. (This should really not be in `share`…)

Agree. I should have pushed the change to `PATH` out of #328538 after [this comment](https://github.com/NixOS/nixpkgs/pull/328538#discussion_r1694307649).

@antholeole, what do you think about just removing this line, since `hop-kak` by your report works sans the PATH adjustment?
