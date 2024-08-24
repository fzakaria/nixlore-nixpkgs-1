From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcalcli: enable tests
Date: Sat, 24 Aug 2024 01:30:24 +0000
Message-ID: <336883.r2258281707@nixpkgs.nixlore.dev>
In-Reply-To: <336883@nixpkgs.nixlore.dev>
References: <336883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336883#pullrequestreview-2258281707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's set `pyproject = true` and add `build-system = [ setuptools ]`.

Also `postPatch` could use `--replace-fail` and `lib.getExe`.
