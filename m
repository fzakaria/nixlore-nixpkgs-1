From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: rename, replace with a symlinkJoin
Date: Thu, 14 Mar 2024 01:33:47 +0000
Message-ID: <295655.c1996232861@nixpkgs.nixlore.dev>
In-Reply-To: <295655@nixpkgs.nixlore.dev>
References: <295655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295655#issuecomment-1996232861
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bonus points: one could introduce a `withPackages` to define the `symlinkJoin`, and then export that as `cudatoolkit.withPackages`

What would a use case for this be?
