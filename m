From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-{tools,python}: update
Date: Sat, 19 Apr 2025 08:57:06 +0000
Message-ID: <398855.c2816617934@nixpkgs.nixlore.dev>
In-Reply-To: <398855@nixpkgs.nixlore.dev>
References: <398855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398855#issuecomment-2816617934
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like `frida-tools` got updated with [59c8d41](https://github.com/NixOS/nixpkgs/commit/59c8d41a413326b74bb0eda87933814fb6b965f0) - I'm not sure if you want to remove that from the PR or not as it's already done?

I was curious about this, since GitHub does not show any merge conflicts at all. I asked in the [Nixpkgs Review Requests](https://matrix.to/#/!zihVdbsMjkhRfMQMXv:nixos.org/$1c4gRdi9CHqq8q8BKgfpvPv1anGQDgRdLUS-WQxUpJU?via=nixos.org&via=matrix.org&via=tchncs.de), and it seems that it doesn't matter:

> git will log the oldest commit on "double patches", assuming you allow previously applied patches (default on github, frowned-upon in some kernel-style patch mailing development)

So it should be good to go, even if I do not remove that commit :)
