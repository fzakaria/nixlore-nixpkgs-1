From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Mon, 23 Oct 2023 17:16:24 +0000
Message-ID: <262686.c1775654507@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1775654507
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I think we can substitute `--pty` with `--pipe`, because `switch-to-configuration` is not an interactive process anyway. I tried this and it works in my configuration, however still gets the same error during the tests.

I think I found a way to fix the issue, opened a PR: https://github.com/NixOS/nixpkgs/pull/262985
