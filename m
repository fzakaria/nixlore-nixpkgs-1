From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Mon, 06 Jan 2025 20:57:10 +0000
Message-ID: <347194.r2532905329@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#pullrequestreview-2532905329
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did the following:
- went through the PR line-by-line, except for a few nits the changes LGTM.
- found no remaining uses of `pytestFlagsArray` or `unittestFlagsArray` in doc/*. 
- found no other `setupPyGlobalFlags` or `setupPyBuildFlags` depending on bash eval or passing spaces.
- build some random python packages to confirm nothing is obviously broken.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
