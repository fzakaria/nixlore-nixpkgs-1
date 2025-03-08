From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: httping
Date: Sat, 08 Mar 2025 21:36:52 +0000
Message-ID: <371491.c2708496254@nixpkgs.nixlore.dev>
In-Reply-To: <371491@nixpkgs.nixlore.dev>
References: <371491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371491#issuecomment-2708496254
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be fixed with https://github.com/NixOS/nixpkgs/pull/386012. That update also needs a tiny change to `passthru.tests.version`. Either a maintainer can push a fix straight to that PR or a manual bump in a separate PR is necessary.
