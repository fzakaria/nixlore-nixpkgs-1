From: "jennydaman" <jennydaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httplz: 1.13.2 -> 2.5.0
Date: Sun, 22 Mar 2026 21:59:14 +0000
Message-ID: <418861.c4107065901@nixpkgs.nixlore.dev>
In-Reply-To: <418861@nixpkgs.nixlore.dev>
References: <418861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418861#issuecomment-4107065901
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased with latest master branch.

@matthiasbeyer I see in https://github.com/NixOS/nixpkgs/pull/474084 you have adopted `httplz`. Please review this PR and its related issues. In summary:

- Currently `httplz` is out-of-date in nixpkgs by nearly 3 years
- Upstream developer of `httplz` strongly disagrees with the idea of committing `Cargo.lock` into git, greatly inconveniencing us as downstream packagers. This has led to discussion of whether `httplz` should be dropped from nixpkgs.
