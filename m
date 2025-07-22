From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2.6.3 -> 2.6.5, fix improper wrapping
Date: Tue, 22 Jul 2025 16:59:23 +0000
Message-ID: <419004.c3103887458@nixpkgs.nixlore.dev>
In-Reply-To: <419004@nixpkgs.nixlore.dev>
References: <419004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419004#issuecomment-3103887458
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
The commit itself looks good but you should apply the commit conventions of nixpkgs ( https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions ). For example, here, you want to update a package version, therefore your commit *and* PR should be something like `far2l: 2.6.3 ->2.6.5`

I advise you rebase your commits to follow this convention, and change the title of your PR :)
