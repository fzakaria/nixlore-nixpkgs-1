From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: texmath
Date: Wed, 22 Jan 2025 17:35:20 +0000
Message-ID: <375884.c2607859472@nixpkgs.nixlore.dev>
In-Reply-To: <375884@nixpkgs.nixlore.dev>
References: <375884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375884#issuecomment-2607859472
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build output says it requires `typst-symbols` >= 0.1.7 and < 0.1.8 but the current version in nixpkgs unstable is 0.1.5.
Perhaps once it gets updated`texmath` will build succesfully.
