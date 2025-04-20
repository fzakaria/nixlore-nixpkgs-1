From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] box2d: 2.4.2 -> 3.1.0
Date: Sun, 20 Apr 2025 10:22:10 +0000
Message-ID: <340470.c2817102807@nixpkgs.nixlore.dev>
In-Reply-To: <340470@nixpkgs.nixlore.dev>
References: <340470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340470#issuecomment-2817102807
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You never answered about keeping 2.x/lite as a parallel version.

Sorry, there has been a long pause in this PR. I have updated it now that 3.1.0 is out and that the CMake issues have been fixed. I have prepared the packaging of [box2d-light](https://github.com/erincatto/box2d-lite) on a separate branch. It builds fine but the CMake contains no rules for installation, so I need to work on it some more.



> 2\. And if you are talking to upstream (unlike me), you should probably add yourself as a maintainer.

My only interaction with upstream happened on Discord a few months ago when I was trying to build 3.0.0. I was facing the aforementioned CMake issues and they told me to wait for 3.1.0.

I can add myself as a maintainer if you wish.
