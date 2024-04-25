From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ki: init at 0-unstable-2023-11-08
Date: Thu, 25 Apr 2024 23:59:45 +0000
Message-ID: <301701.c2078359269@nixpkgs.nixlore.dev>
In-Reply-To: <301701@nixpkgs.nixlore.dev>
References: <301701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301701#issuecomment-2078359269
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this, I discovered that anki doesn't exist as a python module for python 12 so nixpkgs-review fails.

This made me realize that applications don't go in python-modules, and since this is a command-line tool, I packaged it as the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function) specify.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ki
- ki.dist

---

**Edit:** I just realized that a similarly-named tool `ki`, is being proposed in #285902
What should be done in this case?
