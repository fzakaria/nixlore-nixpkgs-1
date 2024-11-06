From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: 3.5.0 -> 3.6.1
Date: Wed, 06 Nov 2024 05:06:48 +0000
Message-ID: <352065.c2458734563@nixpkgs.nixlore.dev>
In-Reply-To: <352065@nixpkgs.nixlore.dev>
References: <352065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352065#issuecomment-2458734563
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @nikstur and @thillux ! Can you make `jitterentropy` input optional (gated behind a `withJitterentropy` argument maybe), as it's only available for Linux platforms? The latest change has prevented `keepassxc` from being able to build on Darwin.

Hi, I'll probably look into this this evening. I see two possible fixes here:
1) fix build of jitterentropy on Darwin
2) your suggestion

I'll start with 1) and switch to 2) if I'm not able to fix the build on Darwin.
