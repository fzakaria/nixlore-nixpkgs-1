From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thanos query.replica-label should be type string
Date: Sun, 10 Dec 2023 23:56:07 +0000
Message-ID: <273432.c1849132827@nixpkgs.nixlore.dev>
In-Reply-To: <273432@nixpkgs.nixlore.dev>
References: <273432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273432#issuecomment-1849132827
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpds Hello, thanks for reporting this issue!

Indeed, it looks like I made a mistake when I updated the Thanos nixos module last time: https://github.com/NixOS/nixpkgs/pull/260089 (commit https://github.com/NixOS/nixpkgs/commit/9abb2a211672132f9f8f591f9f44cab81998a88c)

There have been a lot of deprecations in the Thanos cli since the last module update, and I was wrong about the `query.replica-label` argument. It shouldn't have been changed.

Sorry about that, I'll fix it as soon as I can!
