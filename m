From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 22 Dec 2024 17:23:32 +0000
Message-ID: <347194.c2558527204@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2558527204
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching across the [PyTest source code](https://github.com/pytest-dev/pytest/), I found that it uses the `fnmatch` module from the Python standard library to match the globs against a path PyTest collects in former steps.

If we would like to, we could use the `glob` module from the Python standard library to check with Python if each glob matches some paths in CWD.
