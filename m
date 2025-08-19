From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Tue, 19 Aug 2025 12:39:07 +0000
Message-ID: <425191.c3200593179@nixpkgs.nixlore.dev>
In-Reply-To: <425191@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3200593179
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while preserving `pytest`'s default behaviour of discovering tests in the current working directory.

It seems like this default behavior is not as simple as assumed, see https://github.com/NixOS/nixpkgs/issues/434974#issuecomment-3200589037.

I assume this affects potentially a lot of packages, so I think we should revert this?
