From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitbake-language-server: 0.0.8 -> 0.0.14
Date: Thu, 11 Apr 2024 20:23:59 +0000
Message-ID: <303422.c2050465988@nixpkgs.nixlore.dev>
In-Reply-To: <303422@nixpkgs.nixlore.dev>
References: <303422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303422#issuecomment-2050465988
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Please, rebase.

2) The `release` is missing from commit message body.

> Release: https://github.com/Freed-Wu/bitbake-language-server/releases/tag/0.0.14

3) I kindly ask you to avoid using `nested with`, such as: `meta = with lib;`, it is nested at maintainers, for example. Creates issues in static analysis.
