From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] zfs.latestCompatibleLinuxPackages selects linux-libre; unable to load proprietary firmware
Date: Mon, 16 Sep 2024 01:43:13 +0000
Message-ID: <341867.c2351900012@nixpkgs.nixlore.dev>
In-Reply-To: <341867@nixpkgs.nixlore.dev>
References: <341867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2351900012
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool! Using the default linux kernel, 6.6.51, worked as expected. 

That tells me this is specific to 6.10 and not some general breakage with nixpkgs.

I did look through the 6.9 and 6.10 changelogs and didn't see anything about firmware loading changes. But I didn't read through 6.8 and 6.7.
