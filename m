From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Tue, 15 Jul 2025 10:54:47 +0000
Message-ID: <425191.rc2207147158@nixpkgs.nixlore.dev>
In-Reply-To: <425191.patch.5bf25dffb601@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev> <425191.patch.5bf25dffb601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#discussion_r2207147158
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1319,6 +1319,7 @@ Adding `pytest` is not required, since it is included with `pytestCheckHook`.
>  `enabledTestPaths` and `disabledTestPaths`
>  
>  :   To specify path globs (files or directories) or test items.
> +:   As `pytest` find tests in the current working directory by default, `enabledTestPaths` defaults to `[ "." ]` to simplify overriding.

I wouldn't add the reasoning here, just stating the behavior should be enough.

The why is explained in code and release notes (and potentially when going back to the PR).
