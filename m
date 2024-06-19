From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] cppreference-doc: 20230810 -> 20240610
Date: Wed, 19 Jun 2024 19:23:35 +0000
Message-ID: <321096.c2179349153@nixpkgs.nixlore.dev>
In-Reply-To: <321096@nixpkgs.nixlore.dev>
References: <321096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321096#issuecomment-2179349153
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 321096` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cppreference-doc

I requested the backport, because I would find it very useful to have the updated documentation available in 24.05. The package is not updated often, so if we didn't do it now it would be quite outdated when there is the next update. Pages render fine for me and include documentation up to C++26.
