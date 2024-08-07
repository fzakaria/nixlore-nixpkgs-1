From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] open-webui: init at 0.2.4
Date: Wed, 07 Aug 2024 06:33:20 +0000
Message-ID: <332412.c2272723417@nixpkgs.nixlore.dev>
In-Reply-To: <332412@nixpkgs.nixlore.dev>
References: <332412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332412#issuecomment-2272723417
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @shivaraj-bh can you make sure to backport the remaining PRs until the very latest version of open-webui ?

I have a branch with all the changes upto `0.3.11`, only hurdle was that it involved cherry-picking about 40 commits. You can find the draft  here: https://github.com/NixOS/nixpkgs/pull/332915. I am running `nixpkgs-review` on it for both `x86_64-linux` and `aarch64-darwin` to verify all the packages build as expected.
