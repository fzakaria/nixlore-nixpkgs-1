From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Wed, 16 Oct 2024 11:13:34 +0000
Message-ID: <348568.c2416500258@nixpkgs.nixlore.dev>
In-Reply-To: <348568@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#issuecomment-2416500258
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state of the PR **builds successfully on x86_64-linux, aarch64-darwin and aarch64-linux**. It bugs me a bit that I don't quite know why bypassing the check is necessary all of a sudden, but sometimes you have to accept these things I guess…
