From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.plotnine
Date: Wed, 21 Feb 2024 10:55:17 +0000
Message-ID: <290254.c1956391662@nixpkgs.nixlore.dev>
In-Reply-To: <290254@nixpkgs.nixlore.dev>
References: <290254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290254#issuecomment-1956391662
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- plotnine was fixed on unstable by https://github.com/NixOS/nixpkgs/pull/275438 but not backported
- PR to backport into release-23.11 was just created https://github.com/NixOS/nixpkgs/pull/290407
