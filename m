From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] [Backport release-23.11]: cargo-* tools updates
Date: Sat, 25 May 2024 10:23:36 +0000
Message-ID: <314536.c2131190358@nixpkgs.nixlore.dev>
In-Reply-To: <314536@nixpkgs.nixlore.dev>
References: <314536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314536#issuecomment-2131190358
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `nixpkgs-review` call tried to build `chromium`, which is (as it seems) a reverse dependency of one of the tools I updated here...

I don't think that this is a good idea... I guess the PR should go towards the staging branch, right?

I am not sure whether I need to create a new PR for this, because of the potential ping of dozens of maintainers. @figsoda what do you think?
