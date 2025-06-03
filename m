From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Tue, 03 Jun 2025 23:48:18 +0000
Message-ID: <413747.r2894400257@nixpkgs.nixlore.dev>
In-Reply-To: <413747@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#pullrequestreview-2894400257
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure to use `pyproject = true`, `hash`, `build-system`, `dependencies`, and `pythonImportsCheck`, set `meta.description` and `meta.changelog`, and add `pytestCheckHook` or similar if appropriate.
Also follow the usual conventions regarding formatting, e.g. argument order and white space.
Finally, have a separate commit for each package.
