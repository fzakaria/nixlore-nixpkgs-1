From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6: fix builds by using python311
Date: Wed, 03 Jul 2024 12:12:36 +0000
Message-ID: <324235.c2205932662@nixpkgs.nixlore.dev>
In-Reply-To: <324235@nixpkgs.nixlore.dev>
References: <324235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324235#issuecomment-2205932662
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could get distutils by adding `setuptools` (not sure if normally suffices or by withPackages). But no idea if there are other incompatibilities as well.

I tried that but it failed with the same original `distutils` missing error. I didn't try using `withPackages` though...
