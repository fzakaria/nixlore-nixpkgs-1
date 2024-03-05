From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: don't propagate unnecessary build inputs
Date: Tue, 05 Mar 2024 08:09:38 +0000
Message-ID: <292568.c1978176660@nixpkgs.nixlore.dev>
In-Reply-To: <292568@nixpkgs.nixlore.dev>
References: <292568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292568#issuecomment-1978176660
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run `nixpkgs-review` on top of `nixpkgs-unstable` branch (in hope of reducing number of packages to build), but it still wants to build 30k of packages and needs to download 60k :). I can't do that.
