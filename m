From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Wed, 18 Dec 2024 21:51:12 +0000
Message-ID: <347194.c2552331567@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2552331567
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I checked `disabledTests` but didn't find any relying on bash globbing or eval. Did you?

`python3Packages.semver` uses a globbed `disabledTestPaths`.

I'll implement the `pytest --ignore-glob` you suggest in https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1823311553 to fix it.
