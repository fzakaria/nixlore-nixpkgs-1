From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 22 Dec 2024 17:44:14 +0000
Message-ID: <347194.c2558533979@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2558533979
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we would like to, we could use the `glob` module from the Python standard library to check with Python if each glob matches some paths in CWD.

That would be best, of course.
