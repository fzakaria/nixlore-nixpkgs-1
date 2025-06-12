From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix 'hasNoMaintainers'
Date: Thu, 12 Jun 2025 16:48:04 +0000
Message-ID: <412184.c2967552068@nixpkgs.nixlore.dev>
In-Reply-To: <412184@nixpkgs.nixlore.dev>
References: <412184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412184#issuecomment-2967552068
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After trying out `nixpkgs = import ./. { config.showDerivationWarnings = [ "maintainerless" ]; } ` with some packages, I found that if a package itself is unmaintained, the unmaintained packages it depends on aren't printed. It has nothing to do with this PR though.

And we really have a lot of packages without maintainers at the moment! We should resolve this situation sooner.
