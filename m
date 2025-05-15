From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] degit-rs: init at 0.1.2-unstable-2021-09-22
Date: Thu, 15 May 2025 11:31:08 +0000
Message-ID: <407279.c2883493402@nixpkgs.nixlore.dev>
In-Reply-To: <407279@nixpkgs.nixlore.dev>
References: <407279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407279#issuecomment-2883493402
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I set the `maintainers` field to `[ ]` in the first commit and then populated it in the second commit. Is it acceptable?

It's not that you create an orphaned package then adopt it, but create a package with an initial maintainer.

So please add yourself as a maintainer first. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions.
