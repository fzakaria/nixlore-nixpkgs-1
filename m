From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Mon, 16 Sep 2024 15:14:10 +0000
Message-ID: <340196.c2353209589@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2353209589
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see my issue was mentioned. This happens to me with `dwl` and 1Password's GUI. If I switch the 1Password package to `nixpkgs-unstable`'s `_1password-gui-beta` package, it works.

But it's a bit annoying I have this happen randomly.
