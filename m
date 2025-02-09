From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Sun, 09 Feb 2025 14:27:03 +0000
Message-ID: <370750.c2646327744@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646327744
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally the right thing to do if upstream ships broken symlinks is to just disable the check.

But then, what value does the hook bring? But yes, I guess that'd be preferable over nuking the paths, because then we have a semantic connection between the two (hook and workaround/fix).
