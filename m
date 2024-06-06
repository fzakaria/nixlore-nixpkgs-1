From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/openssh: use upstream's algorithms in "no openssl" example
Date: Thu, 06 Jun 2024 15:09:40 +0000
Message-ID: <317745.r2102267695@nixpkgs.nixlore.dev>
In-Reply-To: <317745@nixpkgs.nixlore.dev>
References: <317745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317745#pullrequestreview-2102267695
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: in principle, although I had to do some digging in the Git history to figure out that it was you who added that test.

What's not clear to me is why you selected those ciphers in the first place and why you changed the existing test instead of adding a new test. Maybe add this to the commit message?

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
