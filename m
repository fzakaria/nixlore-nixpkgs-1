From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libcxx
Date: Wed, 22 Jan 2025 14:26:01 +0000
Message-ID: <375745.c2607390441@nixpkgs.nixlore.dev>
In-Reply-To: <375745@nixpkgs.nixlore.dev>
References: <375745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375745#issuecomment-2607390441
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably disabling the test will be the right thing to do, so I've opened a PR which does that.
