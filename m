From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sat, 21 Dec 2024 11:33:45 +0000
Message-ID: <347194.rc1894608469@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.8be69aee9687@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.8be69aee9687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1894608469
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md

I think it would be good if we could split the additions to the docs into the respective commits, where the relevant changes are made. This way it's much better to understand later on when just looking at a single commit.

So the changes regarding `--ignore-glob` to the respective commit, those for `pytestFlags` as well, etc.

I guess the "docs commit" would then contain only makeWrapperArgs, because we don't have another commit for that anymore.
