From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Thu, 17 Jul 2025 18:53:41 +0000
Message-ID: <425529.c3085095326@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3085095326
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jys1670 sorry I'm a bit unfamiliar with the matters so maybe all this should be obvious, but please be more precise in your comments.

> PyCharm builds and works, and jcef does not segfault in markdown! (unlike the fix from the alternative PR)

what alternative PR. What steps do you use to trigger the segfault ?

> (no theme)

what does that mean ? steps to reproduce ? Screenshot ?

> I think it's better to wait until the __structuredAttrs fix (from https://github.com/NixOS/nixpkgs/pull/425773) gets applied to all JDKs and reaches master.


why ? `jetbrains.jdk` does not build on current master and given the warning I had to disable in `jetbrains.jdk-no-jcef-17` for it to build It's unlikely https://github.com/NixOS/nixpkgs/pull/425773 would be enough for it to build.
